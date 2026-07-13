Meta:
    @group Training
    @requirementId MyTask-0007

Scenario: Navigate to the website homepage
When I open SauceDemo main page

Scenario: Log In
When I login to SauceDemo as ${swagGoodUserName} with password ${swagPassword}
Then `${current-page-url}` is equal to `https://www.saucedemo.com/inventory.html`

Scenario: Add item to the shopping cart
When I click on element located by `id(<itemPageId>)`
Then text `<itemName>` exists
Given I am on page with URL `https://www.saucedemo.com/inventory.html`
When I click on element located by `id(<addToCartButtonId>)`

Examples:
|itemName            |itemPageId        |addToCartButtonId               |
|Sauce Labs Backpack |item_4_title_link |add-to-cart-sauce-labs-backpack |

Scenario: Populate checkout data
When I click on element located by `className(shopping_cart_link)`
When I wait until element located by `id(checkout)` appears
When I click on element located by `id(checkout)`
When I wait until element located by `id(first-name)` appears
When I enter `#{generate(Name.firstName)}` in field located by `id(first-name)`
When I enter `#{generate(regexify '[a-zA-Z]{8}')}` in field located by `id(last-name)`
When I enter `#{generate(regexify '[A-Z]{3}-[0-9]{5}')}` in field located by `id(postal-code)`
When I take screenshot

Scenario: Complete checkout process
When I click on element located by `id(continue)`
When I click on element located by `id(finish)`
When I save text of element located by `xpath(//h2[@class='complete-header'])` to SCENARIO variable `thankYouText`
Given I initialize scenario variable `expectedMessage` with value `#{loadResource(/data/message.txt)}`
Then `${thankYouText}` is equal to `#{eval('${expectedMessage}'.trim())}`
When I take screenshot
