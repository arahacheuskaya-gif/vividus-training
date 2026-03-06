Scenario: Navigate to homepage
When I navigate to SauceDemo website homepage

Scenario: Re-login with different users that can log in and check the inventory
When I login with user `<name>` and password `${swagPassword}`
Then the page has the relative URL '/inventory.html'
When I take screenshot
When I wait until element located by `xpath(//*[contains(text(), "Open Menu")])` appears
When I click on element located by `xpath(//*[contains(text(), "Open Menu")])`
When I wait until element located by `testId(logout-sidebar-link)` appears
When I click on element located by `testId(logout-sidebar-link)`
Examples:
|name                 |
|${swagGoodUserName}  |
|${swagBrokenUserName}|
|${swagSlowUserName}  |

Scenario: Re-login with locked_out user
When I login with user `${swagLockedUserName}` and password `${swagPassword}`
When I wait until element located by `testId(error)` appears
When I take screenshot
