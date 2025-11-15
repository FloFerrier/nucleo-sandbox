#include "unity.h"

#include <stdbool.h>

void setUp(void)
{
    // Nothing
}

void tearDown(void)
{
    // Nothing
}

void test_example_should_pass(void)
{
    TEST_ASSERT_EQUAL(1, true);
}

int main(void)
{
    UNITY_BEGIN();
    RUN_TEST(test_example_should_pass);
    return UNITY_END();
}