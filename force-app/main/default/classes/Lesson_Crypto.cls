
public without sharing class Lesson_Crypto {
    // Weak hashing for demonstration — DO NOT USE IN REAL SYSTEMS
    public static String weakHash(String input) {
        Blob hash = Crypto.generateDigest('MD5', Blob.valueOf(input));
        return EncodingUtil.convertToHex(hash);
    }
}
