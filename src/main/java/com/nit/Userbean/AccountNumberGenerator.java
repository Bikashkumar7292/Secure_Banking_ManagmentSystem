package com.nit.Userbean;

public class AccountNumberGenerator {

    // Shared counter for all users
    private static long nextAccountNo = 100000000000L; // starting number

    // Thread-safe method
    public static synchronized String generateAccountNo() {
        long current = nextAccountNo;  // get current
        nextAccountNo++;               // increment for next user
        return current + "SBI";        // append SBI
    }
}
