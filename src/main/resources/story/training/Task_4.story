Scenario: Navigate to the website homepage
When I open SauceDemo main page
When I ${baselineAction} baseline with name `homepage` ignoring:
|ACCEPTABLE_DIFF_PERCENTAGE|
|5                         |

Scenario: Log in as a User
When I open SauceDemo main page
When I login to SauceDemo as ${swagGoodUserName} with password ${swagPassword}
When I ${baselineAction} baseline with name `loginPage` ignoring:
|ELEMENT                                     |
|By.xpath(//*[@class='inventory_item_img'])|
When I take screenshot
