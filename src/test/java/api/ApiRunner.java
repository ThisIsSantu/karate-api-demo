package api;

import com.intuit.karate.junit5.Karate;
import org.junit.jupiter.api.Tag;

/**
 * Parallel test runner — executes all Karate features concurrently.
 * Configured for CI/CD with Allure reporting.
 *
 * Tags:
 *   smoke      — fast sanity checks (~2 min)
 *   regression — full suite (~15 min)
 *   contract   — schema/contract validation
 *   datadriven — parametrized scenarios
 */
public class ApiRunner {

  @Karate.Test
  @Tag("smoke")
  Karate smoke() {
    return Karate.run()
        .tags("@smoke")
        .relativeTo(getClass());
  }

  @Karate.Test
  @Tag("regression")
  Karate regression() {
    return Karate.run()
        .tags("~@performance")  // exclude perf tests from regression run
        .relativeTo(getClass());
  }

  @Karate.Test
  @Tag("contract")
  Karate contract() {
    return Karate.run()
        .tags("@contract")
        .relativeTo(getClass());
  }
}
