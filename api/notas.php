<?php

/*=============================================
API REST de notas
=============================================*/

header('Content-Type: application/json; charset=utf-8');

require_once __DIR__.'/../app/config.php';
require_once __DIR__.'/../app/db.php';

$metodo = $_SERVER['REQUEST_METHOD'];

/* Lee el cuerpo JSON de la petición */
function cuerpo(){
	return json_decode(file_get_contents('php://input'), true);
}

switch($metodo){

	/*--------- Listar las notas ---------*/
	case 'GET':

		$notas = DB::pdo()->query("SELECT * FROM notas ORDER BY id DESC")->fetchAll();

		echo json_encode($notas);
		break;

	/*--------- Crear una nota ---------*/
	case 'POST':

		$datos = cuerpo();

		if(empty($datos['titulo'])){

			http_response_code(400);
			echo json_encode(array('error' => 'El titulo es obligatorio'));
			exit;

		}

		$stmt = DB::pdo()->prepare("INSERT INTO notas (titulo, contenido) VALUES (:titulo, :contenido)");
		$stmt->execute(array(
			'titulo' => trim($datos['titulo']),
			'contenido' => isset($datos['contenido']) ? trim($datos['contenido']) : ''
		));

		http_response_code(201);
		echo json_encode(array(
			'id' => DB::pdo()->lastInsertId(),
			'titulo' => $datos['titulo']
		));
		break;

	/*--------- Actualizar una nota ---------*/
	case 'PUT':

		$datos = cuerpo();

		if(empty($datos['id'])){

			http_response_code(400);
			echo json_encode(array('error' => 'Falta el id de la nota'));
			exit;

		}

		$stmt = DB::pdo()->prepare("UPDATE notas SET titulo = :titulo, contenido = :contenido WHERE id = :id");
		$stmt->execute(array(
			'titulo' => trim($datos['titulo']),
			'contenido' => trim($datos['contenido']),
			'id' => $datos['id']
		));

		echo json_encode(array('mensaje' => 'Nota actualizada'));
		break;

	/*--------- Eliminar una nota ---------*/
	case 'DELETE':

		$id = isset($_GET['id']) ? (int) $_GET['id'] : 0;

		$stmt = DB::pdo()->prepare("DELETE FROM notas WHERE id = :id");
		$stmt->execute(array('id' => $id));

		echo json_encode(array('mensaje' => 'Nota eliminada'));
		break;

	default:

		http_response_code(405);
		echo json_encode(array('error' => 'Metodo no permitido'));

}
