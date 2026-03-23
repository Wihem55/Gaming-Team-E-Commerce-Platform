<?php
spl_autoload_register('myAutoLoader');

function myAutoLoader($className) {
    $url = $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI'];

    if (strpos($url, 'includes') !== false) {
        $modelPath = "../models/";
        $controllerPath = "../controlleurs/";
    } else {
        $modelPath = "models/";
        $controllerPath = "controlleurs/";
    }

    $extension = ".class.php";

    if (file_exists($modelPath . $className . $extension)) {
        require_once $modelPath . $className . $extension;
    } elseif (file_exists($controllerPath . $className . $extension)) {
        require_once $controllerPath . $className . $extension;
    }
}
