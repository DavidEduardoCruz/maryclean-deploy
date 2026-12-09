<?php
// Enruta: /api/* -> CodeIgniter 4 ; archivos existentes -> estaticos ; resto -> index.html (SPA)
$path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH) ?? '/';

if ($path === '/api' || strpos($path, '/api/') === 0) {
    $_SERVER['SCRIPT_NAME']     = '/index.php';
    $_SERVER['PHP_SELF']        = '/index.php';
    $_SERVER['SCRIPT_FILENAME'] = '/app/backend/public/index.php';
    chdir('/app/backend/public');
    require '/app/backend/public/index.php';
    return true;
}

$file = '/app/frontend' . $path;
if ($path !== '/' && is_file($file)) {
    return false; // el servidor entrega el archivo estatico
}

header('Content-Type: text/html; charset=utf-8');
readfile('/app/frontend/index.html');
return true;
