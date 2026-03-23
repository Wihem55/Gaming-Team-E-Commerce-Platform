<?php

class Signup extends Dbhandler {

    protected function setUser($username, $pwd, $email, $privilegeLevel=0, $attempt=3) {
        $sql = "INSERT INTO Members (Username, Password, Email, PrivilegeLevel, Attempt, RegisteredDate) VALUES (?, ?, ?, ?, ?, ?);";
        $stmt = $this->conn()->prepare($sql);

        if (!$stmt) {
            header("location: ../signup.php?error=stmtfailed");
            exit();
        }

        $hashedPwd = password_hash($pwd, PASSWORD_DEFAULT);
        $registerDate = date("Y-m-d");

        // Lier les paramètres
        if (!$stmt->bind_param("sssisi", $username, $hashedPwd, $email, $privilegeLevel, $attempt, $registerDate)) {
            header("location: ../signup.php?error=stmtfailed");
            exit();
        }

        // Exécutez la requête sans aucun argument
        if (!$stmt->execute()) {
            header("location: ../signup.php?error=stmtfailed");
            exit();
        }

        // Création du panier pour l'utilisateur
        $memberID = $stmt->insert_id;
        $sql = "INSERT INTO Orders(MemberID) VALUES (?);";
        $stmt = $this->conn()->prepare($sql);

        if (!$stmt) {
            header("location: ../signup.php?error=stmtfailed");
            exit();
        }

        if (!$stmt->bind_param("i", $memberID)) {
            header("location: ../signup.php?error=stmtfailed");
            exit();
        }

        if (!$stmt->execute()) {
            header("location: ../signup.php?error=stmtfailed");
            exit();
        }

        $stmt->close();
    }

    protected function checkUser($username, $email) {
        $sql = "SELECT Username FROM Members WHERE Username = ? OR Email = ?;";
        $stmt = $this->conn()->prepare($sql);

        if (!$stmt) {
            header("location: ../login.php?error=stmtfailed");
            exit();
        }

        $stmt->bind_param("ss", $username, $email);
        $stmt->execute();
        
        $result = $stmt->get_result();

        if ($row = $result->fetch_assoc()) {
            return $row;
        } else {
            return false;
        }

        $stmt->close();
    }
}