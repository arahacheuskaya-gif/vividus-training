Scenario: navigate to homepage
When I navigate to SauceDemo website homepage

Scenario: login and see the inventory
When I login with user `${swagLockedUserName}` and password `${swagPassword}`
Then the page has the relative URL '/inventory.html'
Then number of elements found by `testId(inventory-item-description)` is = `6`
