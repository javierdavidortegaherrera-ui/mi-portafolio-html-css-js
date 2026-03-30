/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package newPass;

import java.security.SecureRandom;

public class newPass {
    public static String generar() {
        SecureRandom random = new SecureRandom();
        String caracteres = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder nuevaPass = new StringBuilder(8);

        for (int i = 0; i < 8; i++) {
            int indice = random.nextInt(caracteres.length());
            nuevaPass.append(caracteres.charAt(indice));
        }

        return nuevaPass.toString();
    }
}