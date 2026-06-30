package gorest;

import com.intuit.karate.junit5.Karate;

class GoRestTest {

    @Karate.Test
    Karate testUsersApi() {
        return Karate.run("users").relativeTo(getClass());
    }
}
