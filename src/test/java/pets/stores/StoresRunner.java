package pets.stores;

import com.intuit.karate.junit5.Karate;

class StoresRunner {

    @Karate.Test
    Karate testStores() {
        return Karate.run("stores").relativeTo(getClass());
    }
}
