Scenario: Navigate to homepage
When I navigate to SauceDemo website homepage
When I ${baselineAction} baseline with name `SauceDemo-Homepage` ignoring:
|ACCEPTABLE_DIFF_PERCENTAGE|
|5                         |

Scenario: Re-login with different users that can log in and check the inventory
When I login with user `${swagBrokenUserName}` and password `${swagPassword}`
Then the page has the relative URL '/inventory.html'
When I ${baselineAction} baseline with name `inventory` ignoring:
|ELEMENT               |
|testId(inventory-item)|
