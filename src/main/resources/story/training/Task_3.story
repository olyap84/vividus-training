Scenario: Log in to SauceDemo as all users
When I open SauceDemo main page
When I login to SauceDemo as <userName> with password <userPassword>
When I take screenshot

Examples:
|userName|userPassword|
|${swagGoodUserName}|${swagPassword}|
|${swagLockedUserName}|${swagPassword}|
|${swagBrokenUserName}|${swagPassword}|
|${swagSlowUserName}|${swagPassword}|
