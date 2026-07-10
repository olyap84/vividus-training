Scenario: Log in and verify inventory page
When I open SauceDemo main page
When I login to SauceDemo as ${swagLockedUserName} with password ${swagPassword}
Then `${current-page-url}` is equal to `https://www.saucedemo.com/inventory.html`
Then number of elements found by `xpath(//*[@data-test="inventory-item"])` is equal to `6`
