Meta:
    @group Training
    @requirementId MyTask-0006

Lifecycle:
Examples:
|userName                |userPassword    |
|${swagGoodUserName}     |${swagPassword} |
|${swagSlowUserName}     |${swagPassword} |

Scenario: Navigate to the website homepage
When I open SauceDemo main page

Scenario: Log In
When I login to SauceDemo as <userName> with password <userPassword>
Then `${current-page-url}` is equal to `https://www.saucedemo.com/inventory.html`

Scenario: Add item to the shopping cart
When I click on element located by `id(<itemPageId>)`
Then text `<itemName>` exists
Given I am on page with URL `https://www.saucedemo.com/inventory.html`
When I click on element located by `id(<addToCartButtonId>)`

Examples:
|itemName                |itemPageId           |addToCartButtonId                    |
|Sauce Labs Backpack     |item_4_title_link    |add-to-cart-sauce-labs-backpack      |
|Sauce Labs Bike Light   |item_0_title_link    |add-to-cart-sauce-labs-bike-light    |
|Sauce Labs Bolt T-Shirt |item_1_title_link    |add-to-cart-sauce-labs-bolt-t-shirt  |

Scenario: Validate the num of items in the shopping cart
Given I am on page with URL `https://www.saucedemo.com/cart.html`
Then number of elements found by `xpath(//div[@class='cart_item'])` is equal to `3`

Scenario: Log Out
When I click on element located by `id(react-burger-menu-btn)`
When I wait until element located by `id(logout_sidebar_link)` appears
When I click on element located by `id(reset_sidebar_link)`
When I click on element located by `id(logout_sidebar_link)`
Then `${current-page-url}` is equal to `https://www.saucedemo.com/`
