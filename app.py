from flask import Flask, render_template, request, redirect, url_for, flash, session
from sklearn.feature_extraction.text import CountVectorizer
from sklearn.metrics.pairwise import cosine_similarity
from datetime import datetime
import pymysql

app = Flask(__name__)
app.secret_key = 'rahasia'

# Koneksi database aplikasi_siti
db = pymysql.connect(host="localhost", user="root", password="", database="aplikasi_siti2")
cursor = db.cursor()

# ROUTES
# Halaman Utama
@app.route('/')
def beranda():
    return render_template('beranda.html')

# Tentang
@app.route('/tentang')
def tentang():
    return render_template('tentang.html')

# Riwayat
@app.route('/riwayat')
def riwayat():
    if 'pengguna' not in session:
        flash('Silakan login terlebih dahulu', 'warning')
        return redirect(url_for('login'))

    id_pengguna = session['pengguna']['id_pengguna']

    # Ambil semua riwayat milik pengguna
    cursor.execute("SELECT * FROM riwayat WHERE id_pengguna=%s ORDER BY tanggal DESC", (id_pengguna,))
    hasil_riwayat = cursor.fetchall()
    kolom_riwayat = [col[0] for col in cursor.description]
    riwayat_list = [dict(zip(kolom_riwayat, r)) for r in hasil_riwayat]

    # Ambil semua riwayat_detail untuk pengguna ini
    id_riwayat_all = [r['id_riwayat'] for r in riwayat_list]
    rekomendasi_map = {}

    if id_riwayat_all:
        format_ids = ','.join(['%s'] * len(id_riwayat_all))
        query = f"""
            SELECT d.id_riwayat, r.merek 
            FROM riwayat_detail d
            JOIN rekomendasi r ON r.id_rekomendasi = d.id_rekomendasi
            WHERE d.id_riwayat IN ({format_ids})
        """
        cursor.execute(query, id_riwayat_all)
        rekom_raw = cursor.fetchall()

        for id_riwayat, merek in rekom_raw:
            rekomendasi_map.setdefault(id_riwayat, []).append(merek)

    # Gabungkan hasil riwayat dengan daftar merek rekomendasi
    for r in riwayat_list:
        r['rekomendasi'] = ', '.join(rekomendasi_map.get(r['id_riwayat'], []))

    return render_template('riwayat.html', riwayat=riwayat_list)

# Riwayat Detail
@app.route('/riwayat/detail/<int:id>')
def riwayat_detail(id):
    if 'pengguna' not in session:
        flash('Silakan login terlebih dahulu', 'info')
        return redirect(url_for('login'))

    # Ambil info riwayat
    cursor.execute("SELECT * FROM riwayat WHERE id_riwayat = %s", (id,))
    riwayat_row = cursor.fetchone()
    if not riwayat_row:
        flash('Data riwayat tidak ditemukan', 'danger')
        return redirect(url_for('riwayat'))

    kolom_riwayat = [col[0] for col in cursor.description]
    riwayat = dict(zip(kolom_riwayat, riwayat_row))

    # Ambil detail join rekomendasi
    cursor.execute("""
        SELECT r.*, d.skor FROM riwayat_detail d
        JOIN rekomendasi r ON r.id_rekomendasi = d.id_rekomendasi
        WHERE d.id_riwayat = %s
    """, (id,))
    hasil_detail = cursor.fetchall()
    kolom_detail = [col[0] for col in cursor.description]
    detail = [dict(zip(kolom_detail, row)) for row in hasil_detail]

    return render_template('riwayat_detail.html', riwayat=riwayat, detail=detail)

# Profil Pengguna
@app.route('/profil', methods=['GET', 'POST'])
def profil():
    if 'pengguna' not in session:
        flash('Silakan login terlebih dahulu', 'warning')
        return redirect(url_for('login'))

    id_pengguna = session['pengguna']['id_pengguna']

    if request.method == 'POST':
        nama = request.form['nama']
        username = request.form['username']
        password = request.form['password']

        cursor.execute("""
            UPDATE pengguna 
            SET nama=%s, username=%s, password=%s 
            WHERE id_pengguna=%s
        """, (nama, username, password, id_pengguna))
        db.commit()

        # Perbarui data di session
        cursor.execute("SELECT * FROM pengguna WHERE id_pengguna=%s", (id_pengguna,))
        row = cursor.fetchone()
        kolom = [col[0] for col in cursor.description]
        pengguna_baru = dict(zip(kolom, row))
        session['pengguna'] = pengguna_baru

        flash('Profil berhasil diperbarui', 'success')
        return redirect(url_for('profil'))

    # Ambil data profil saat ini
    cursor.execute("SELECT * FROM pengguna WHERE id_pengguna=%s", (id_pengguna,))
    pengguna = cursor.fetchone()
    kolom = [col[0] for col in cursor.description]
    data = dict(zip(kolom, pengguna))

    return render_template('profil.html', pengguna=data)

# Register
@app.route('/register', methods=['GET', 'POST'])
def register():
    if request.method == 'POST':
        username = request.form['username']
        password = request.form['password']
        nama = request.form['nama']
        no_wa = request.form['no_wa']
        

        cursor.execute("SELECT * FROM pengguna WHERE username=%s", (username,))
        if cursor.fetchone():
            flash("Username sudah terdaftar, gunakan username lain")
            return redirect(url_for('register'))

        cursor.execute(
            "INSERT INTO pengguna (username, password, nama, no_wa) VALUES (%s, %s, %s, %s)",
            (username, password, nama, no_wa)
        )
        db.commit()
        flash("Registrasi berhasil, silakan login")
        return redirect(url_for('login'))

    return render_template('registrasi.html')

# Login
@app.route('/login', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        username = request.form['username']
        password = request.form['password']

        cursor.execute("SELECT * FROM admin WHERE username=%s AND password=%s", (username, password))
        admin = cursor.fetchone()

        if admin:
            session['admin'] = admin
            flash('Login Admin berhasil', 'success')
            return redirect(url_for('admin_beranda'))

        cursor.execute("SELECT * FROM pengguna WHERE username=%s AND password=%s", (username, password))
        pengguna = cursor.fetchone()

        if pengguna:
            kolom = [col[0] for col in cursor.description]
            pengguna_dict = dict(zip(kolom, pengguna))
            session['pengguna'] = pengguna_dict
            flash('Login Pengguna berhasil', 'success')
            return redirect(url_for('rekomendasi'))

        flash('Username atau password salah', 'danger')

    return render_template('login.html')

# Rekomendasi
@app.route('/rekomendasi', methods=['GET', 'POST'])
def rekomendasi():
    if 'pengguna' not in session:
        flash('Silakan login terlebih dahulu', 'info')
        return redirect(url_for('login'))

    hasil = []
    perhitungan = []
    kategori = []
    jenis = []
    warna = []

    if request.method == 'POST':
        kategori = request.form.getlist('kategori_produk[]')
        jenis = request.form.getlist('jenis_kulit[]')
        warna = request.form.getlist('warna_kulit[]')
        simpan = request.form.get('simpan')

        # Gabungkan input user
        user_input = ' '.join(kategori + jenis + warna).lower()

        # Ambil data dari tabel rekomendasi
        cursor.execute("SELECT * FROM rekomendasi")
        hasil_raw = cursor.fetchall()
        kolom = [col[0] for col in cursor.description]
        data = [dict(zip(kolom, row)) for row in hasil_raw]

        docs = []
        label_data = []

        for row in data:
            text = f"{row['kategori_produk']} {row['jenis_kulit']} {row['warna_kulit']}".lower()
            docs.append(text)
            label_data.append(row)

        # Hitung cosine similarity
        vectorizer = CountVectorizer()
        vectors = vectorizer.fit_transform([user_input] + docs)
        cosine_sim = cosine_similarity(vectors[0:1], vectors[1:]).flatten()

        # Normalisasi dan hitung skor gabungan
        max_terjual = max(row.get('terjual_per_bulan', 1) or 1 for row in label_data)

        for i, score in enumerate(cosine_sim):
            normalized_score = round(score, 3)
            terjual = label_data[i].get('terjual_per_bulan', 0) or 0
            normalized_sales = round(terjual / max_terjual, 3)

            final_score = round(0.6 * normalized_score + 0.4 * normalized_sales, 3)

            label_data[i]['score'] = normalized_score
            label_data[i]['final_score'] = final_score

            perhitungan.append({
                'produk': label_data[i]['merek'],
                'detail': docs[i],
                'score': normalized_score,
                'terjual': terjual,
                'final_score': final_score
            })

        # Urutkan hasil berdasarkan final_score tertinggi
        hasil = sorted(label_data, key=lambda x: x['final_score'], reverse=True)

        # Simpan riwayat jika dipilih
        if simpan == 'ya' and hasil:
            id_pengguna = session['pengguna']['id_pengguna']
            kategori_str = ', '.join(kategori)
            jenis_str = ', '.join(jenis)
            warna_str = ', '.join(warna)

            cursor.execute("""
                INSERT INTO riwayat (id_pengguna, tanggal, pilihan_kategori_produk, pilihan_jenis_kulit, pilihan_warna_kulit)
                VALUES (%s, %s, %s, %s, %s)
            """, (id_pengguna, datetime.now(), kategori_str, jenis_str, warna_str))
            db.commit()

            cursor.execute("SELECT LAST_INSERT_ID()")
            id_riwayat = cursor.fetchone()[0]

            for item in hasil[:3]:  # Simpan 3 teratas
                cursor.execute("""
                    INSERT INTO riwayat_detail (id_riwayat, id_rekomendasi, skor)
                    VALUES (%s, %s, %s)
                """, (id_riwayat, item['id_rekomendasi'], item['score']))
            db.commit()
            flash('Riwayat berhasil disimpan!', 'success')

    return render_template('rekomendasi.html',
                           hasil=hasil,
                           perhitungan=perhitungan,
                           kategori_terpilih=kategori,
                           jenis_terpilih=jenis,
                           warna_terpilih=warna)

# Admin Beranda
@app.route('/admin/beranda')
def admin_beranda():
    if 'admin' not in session:
        flash('Anda harus login', 'info')
        return redirect(url_for('login'))
    return render_template('admin/beranda.html')


# Admin Profil
@app.route('/admin/profil', methods=['GET', 'POST'])
def admin_profil():
    if 'admin' not in session:
        flash('Anda harus login', 'info')
        return redirect(url_for('login'))

    id_admin = session['admin'][0]

    if request.method == "POST":
        nama = request.form['nama']
        password = request.form['password']

        if password:
            query = "UPDATE admin SET nama=%s, password=%s WHERE id_admin=%s"
            cursor.execute(query, (nama, password, id_admin))
        else:
            query = "UPDATE admin SET nama=%s WHERE id_admin=%s"
            cursor.execute(query, (nama, id_admin))

        db.commit()
        flash('Profil berhasil diperbarui')
        return redirect(url_for('admin_profil'))

    cursor.execute("SELECT * FROM admin WHERE id_admin=%s", (id_admin,))
    admin = cursor.fetchone()
    return render_template('admin/profil.html', admin=admin)


# Admin Rekomendasi
@app.route('/admin/rekomendasi')
def admin_rekomendasi():
    if 'admin' not in session:
        flash('Anda Harus Login', 'info')
        return redirect(url_for('login'))

    cursor.execute("SELECT * FROM rekomendasi")
    hasil = cursor.fetchall()

    kolom = [kol[0] for kol in cursor.description]
    data = [dict(zip(kolom, row)) for row in hasil]

    return render_template('admin/rekomendasi.html', data=data)

# Admin Rekomendasi Ubah
@app.route('/admin/rekomendasi/ubah/<int:id>', methods=['GET', 'POST'])
def admin_rekomendasi_ubah(id):
    if 'admin' not in session:
        flash('Anda Harus Login', 'info')
        return redirect(url_for('login'))

    # Ambil data untuk form awal
    cursor.execute("SELECT * FROM rekomendasi WHERE id_rekomendasi=%s", (id,))
    hasil = cursor.fetchone()

    if not hasil:
        flash('Data tidak ditemukan', 'danger')
        return redirect(url_for('admin_rekomendasi'))

    kolom = [kol[0] for kol in cursor.description]
    data = dict(zip(kolom, hasil))

    if request.method == 'POST':
        try:
            sql = """
                UPDATE rekomendasi SET 
                    merek=%s, kategori_produk=%s, jenis_kulit=%s, warna_kulit=%s, 
                    varian_produk=%s, hasil_akhir=%s, tekstur=%s, undertone=%s, 
                    harga=%s, terjual_per_bulan=%s 
                WHERE id_rekomendasi=%s
            """
            val = (
                request.form['merek'],
                request.form['kategori_produk'],
                request.form['jenis_kulit'],
                request.form['warna_kulit'],
                request.form['varian_produk'],
                request.form['hasil_akhir'],
                request.form['tekstur'],
                request.form['undertone'],
                request.form['harga'],
                request.form['terjual_per_bulan'],
                id
            )
            cursor.execute(sql, val)
            db.commit()
            flash('Data berhasil diubah', 'success')
            return redirect(url_for('admin_rekomendasi'))  # ganti ke halaman daftar rekomendasi
        except Exception as e:
            db.rollback()
            flash(f'Gagal mengubah data: {str(e)}', 'danger')

    return render_template('admin/rekomendasi_ubah.html', data=data)


# Admin Rekomendasi Hapus
@app.route('/admin/rekomendasi/hapus/<int:id>')
def admin_rekomendasi_hapus(id):
    if 'admin' not in session:
        flash('Anda Harus Login', 'info')
        return redirect(url_for('login'))

    cursor.execute("DELETE FROM rekomendasi WHERE id_rekomendasi=%s", (id,))
    db.commit()

    flash('Data berhasil dihapus', 'success')
    return redirect(url_for('admin_rekomendasi'))

# admin rekomendasi Tambah
@app.route('/admin/rekomendasi/tambah', methods=['GET', 'POST'])
def admin_rekomendasi_tambah():
    if 'admin' not in session:
        flash('Anda Harus Login', 'info')
        return redirect(url_for('login'))

    if request.method == 'POST':
        merek = request.form['merek']
        kategori_produk = request.form['kategori_produk']
        jenis_kulit = request.form['jenis_kulit']
        warna_kulit = request.form['warna_kulit']
        varian_produk = request.form['varian_produk']
        hasil_akhir = request.form['hasil_akhir']
        tekstur = request.form['tekstur']
        undertone = request.form['undertone']
        harga = request.form['harga']
        terjual_per_bulan = request.form['terjual_per_bulan']

        try:
            sql = """
                INSERT INTO rekomendasi (
                    merek, kategori_produk, jenis_kulit, warna_kulit, 
                    varian_produk, hasil_akhir, tekstur, undertone, 
                    harga, terjual_per_bulan
                ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
            """
            val = (
                merek, kategori_produk, jenis_kulit, warna_kulit, 
                varian_produk, hasil_akhir, tekstur, undertone, 
                harga, terjual_per_bulan
            )
            cursor.execute(sql, val)
            db.commit()
            flash('Data rekomendasi berhasil ditambahkan', 'success')
            return redirect(url_for('admin_rekomendasi_tambah'))

        except Exception as e:
            db.rollback()
            flash(f'Gagal menambahkan data: {str(e)}', 'danger')

    return render_template('admin/rekomendasi_tambah.html')


# Admin Pengguna
@app.route('/admin/pengguna')
def admin_pengguna():
    if 'admin' not in session:
        flash('Anda Harus Login', 'info')
        return redirect(url_for('login'))

    cursor.execute("SELECT * FROM pengguna")
    hasil = cursor.fetchall()

    kolom = [kol[0] for kol in cursor.description]
    data = [dict(zip(kolom, row)) for row in hasil]

    return render_template('admin/pengguna.html', data=data)

# Admin Pengguna - Tambah Pengguna
@app.route('/admin/pengguna/tambah', methods=['GET', 'POST'])
def admin_pengguna_tambah():
    if 'admin' not in session:
        flash('Anda Harus Login', 'info')
        return redirect(url_for('login'))

    if request.method == 'POST':
        username = request.form['username']
        password = request.form['password']
        nama = request.form['nama']
        no_wa = request.form['no_wa']
        alamat = request.form['alamat']
        jenis = request.form['jenis']

        cursor.execute(
            "INSERT INTO pengguna (username, password, nama, no_wa, alamat, jenis) VALUES (%s, %s, %s, %s, %s, %s)",
            (username, password, nama, no_wa, alamat, jenis)
        )
        db.commit()
        flash("Data berhasil tersimpan", "success")
        return redirect(url_for('admin_pengguna'))

    return render_template('admin/pengguna_tambah.html')

# Admin Pengguna - Ubah Pengguna
@app.route('/admin/pengguna/ubah/<int:id>', methods=['GET', 'POST'])
def admin_pengguna_ubah(id):
    if 'admin' not in session:
        flash('Anda Harus Login', 'info')
        return redirect(url_for('login'))

    if request.method == 'POST':
        username = request.form['username']
        password = request.form['password']
        nama = request.form['nama']
        no_wa = request.form['no_wa']
        alamat = request.form['alamat']
        jenis = request.form['jenis']

        cursor.execute(
            "UPDATE pengguna SET username=%s, password=%s, nama=%s, no_wa=%s, alamat=%s, jenis=%s WHERE id_pengguna=%s", 
            (username, password, nama, no_wa, alamat, jenis, id)
        )
        db.commit()
        flash('Data berhasil terupdate', 'success')
        return redirect(url_for('admin_pengguna'))

    # Ambil data pengguna berdasarkan id
    cursor.execute("SELECT * FROM pengguna WHERE id_pengguna=%s", (id,))
    hasil = cursor.fetchone()
    kolom = [kol[0] for kol in cursor.description]
    pengguna = dict(zip(kolom, hasil))

    return render_template('admin/pengguna_ubah.html', pengguna=pengguna)


# Admin pengguna - Hapus Pengguna
@app.route('/admin/pengguna/hapus/<int:id>')
def admin_pengguna_hapus(id):
    if 'admin' not in session:
        flash('Anda Harus Login', 'info')
        return redirect(url_for('login'))

    cursor.execute('DELETE FROM pengguna WHERE id_pengguna = %s', (id,))
    db.commit()
    flash('Data pengguna berhasil terhapus', 'success')
    return redirect(url_for('admin_pengguna'))



# Admin Riwayat
@app.route('/admin/riwayat')
def admin_riwayat():
    if 'admin' not in session:
        flash('Silakan login terlebih dahulu', 'warning')
        return redirect(url_for('login'))

    # JOIN riwayat dengan pengguna
    cursor.execute("""
        SELECT r.*, p.nama AS nama_pengguna 
        FROM riwayat r
        JOIN pengguna p ON r.id_pengguna = p.id_pengguna
        ORDER BY r.tanggal DESC
    """)
    hasil_riwayat = cursor.fetchall()
    kolom_riwayat = [col[0] for col in cursor.description]
    riwayat_list = [dict(zip(kolom_riwayat, r)) for r in hasil_riwayat]

    # Ambil id riwayat
    id_riwayat_all = [r['id_riwayat'] for r in riwayat_list]
    rekomendasi_map = {}

    if id_riwayat_all:
        format_ids = ','.join(['%s'] * len(id_riwayat_all))
        query = f"""
            SELECT d.id_riwayat, r.merek 
            FROM riwayat_detail d
            JOIN rekomendasi r ON r.id_rekomendasi = d.id_rekomendasi
            WHERE d.id_riwayat IN ({format_ids})
        """
        cursor.execute(query, id_riwayat_all)
        rekom_raw = cursor.fetchall()

        for id_riwayat, merek in rekom_raw:
            rekomendasi_map.setdefault(id_riwayat, []).append(merek)

    for r in riwayat_list:
        r['rekomendasi'] = ', '.join(rekomendasi_map.get(r['id_riwayat'], []))

    return render_template('admin/riwayat.html', riwayat=riwayat_list)

# Riwayat Detail
@app.route('/admin/riwayat/detail/<int:id>')
def admin_riwayat_detail(id):
    if 'admin' not in session:
        flash('Silakan login terlebih dahulu', 'warning')
        return redirect(url_for('login'))

    # JOIN riwayat dengan pengguna
    cursor.execute("""
        SELECT r.*, p.nama AS nama_pengguna
        FROM riwayat r
        JOIN pengguna p ON r.id_pengguna = p.id_pengguna
        WHERE r.id_riwayat = %s
    """, (id,))
    hasil = cursor.fetchone()
    if not hasil:
        flash('Data riwayat tidak ditemukan', 'danger')
        return redirect(url_for('admin_riwayat'))

    kolom = [col[0] for col in cursor.description]
    riwayat = dict(zip(kolom, hasil))

    # Ambil detail rekomendasi
    query = """
        SELECT r.*, d.skor
        FROM riwayat_detail d
        JOIN rekomendasi r ON r.id_rekomendasi = d.id_rekomendasi
        WHERE d.id_riwayat = %s
        ORDER BY d.skor DESC
    """
    cursor.execute(query, (id,))
    detail = cursor.fetchall()
    kolom_detail = [col[0] for col in cursor.description]
    rekomendasi_list = [dict(zip(kolom_detail, d)) for d in detail]

    return render_template('admin/riwayat_detail.html', riwayat=riwayat, rekomendasi=rekomendasi_list)


# Log Out
@app.route('/logout')
def logout():
    session.clear()
    flash('Anda berhasil logout', 'info')
    return redirect(url_for('beranda'))


if __name__ == '__main__':
    app.run(debug=True)
