<?php
include "koneksi.php";
$op = $_GET['op'] ?? '';

if ($op == 'list') {
    $sql = mysqli_query($conn, "SELECT * FROM bonavie ORDER BY kode_produk ASC");
    $data = [];
    while ($row = mysqli_fetch_assoc($sql)) {
        $data[] = $row;
    }
    echo json_encode($data);
}

elseif ($op == 'insert') {
    $id    = $_POST['kode_produk'];
    $nama  = $_POST['nama'];
    $harga = $_POST['harga'];
    $stok  = $_POST['stok'];
    $foto  = $_POST['foto'];
    $q = mysqli_query($conn, "INSERT INTO bonavie (kode_produk,nama,harga,stok,foto) VALUES ('$id','$nama','$harga','$stok','$foto')");
    echo json_encode(['status' => $q ? 'sukses' : 'gagal']);
}

elseif ($op == 'update') {
    $id    = $_POST['kode_produk'];
    $nama  = $_POST['nama'];
    $harga = $_POST['harga'];
    $stok  = $_POST['stok'];
    $foto  = $_POST['foto'];
    $q = mysqli_query($conn, "UPDATE bonavie SET nama='$nama', harga='$harga', stok='$stok', foto='$foto' WHERE kode_produk='$id'");
    echo json_encode(['status' => $q ? 'sukses' : 'gagal']);
}

elseif ($op == 'delete') {
    $id = $_POST['kode_produk'];
    $q = mysqli_query($conn, "DELETE FROM bonavie WHERE kode_produk='$id'");
    echo json_encode(['status' => $q ? 'sukses' : 'gagal']);
}
?>