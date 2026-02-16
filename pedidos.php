<?php
include "db.php";
if (isset($_POST['add'])) { $id = $_POST['id']; $idc = $_POST['idc']; $idp = $_POST['idp']; $f = $_POST['f'];
mysqli_query($conexion, "INSERT INTO pedidos VALUES ($id, $idc, $idp, '$f')"); }
$res = mysqli_query($conexion, "SELECT p.id_pedido, c.nombre as cli, pr.nombre as pro, p.fecha FROM pedidos p, clientes c, productos pr WHERE p.id_cliente = c.id_cliente AND p.id_producto = pr.id_producto");
?>

<h2>Pedidos</h2>
<form method="POST">
ID: <input type="number" name="id"> ID_Cli: <input type="number" name="idc"> ID_Prod: <input type="number" name="idp"> Fecha: <input type="date" name="f">
<input type="submit" name="add" value="Crear">
</form>
<table border="1">
<tr><th>ID</th><th>Cliente</th><th>Producto</th><th>Fecha</th></tr>
<?php while($f = mysqli_fetch_array($res)){ ?>
<tr><td><?php echo $f['id_pedido']; ?></td><td><?php echo $f['cli']; ?></td><td><?php echo $f['pro']; ?></td><td><?php echo $f['fecha']; ?></td></tr>
<?php } ?>
</table>
