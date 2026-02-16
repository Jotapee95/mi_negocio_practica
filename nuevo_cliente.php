<?php
include "db.php";
if(isset($_POST['s'])){
$i=$_POST['i']; $n=$_POST['n']; $e=$_POST['e']; $t=$_POST['t'];
mysqli_query($conexion,"INSERT INTO clientes VALUES ($i,'$n','$e','$t',0)");
header("Location: clientes.php");
}
?>
<form method="POST">
ID: <input type="number" name="i"> Nom: <input type="text" name="n"> Email: <input type="text" name="e"> Tel: <input type="text" name="t">
<input type="submit" name="s" value="Guardar">
</form>
