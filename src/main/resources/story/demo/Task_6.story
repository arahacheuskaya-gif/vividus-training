Lifecycle:
Examples:
|user               |
|${swagGoodUserName}|
|${swagSlowUserName}|

Scenario: login and see the inventory
When I navigate to SauceDemo website homepage
When I login with user `<user>` and password `${swagPassword}`
Then the page has the relative URL '/inventory.html'
Then number of elements found by `testId(inventory-item-description)` is = `6`

Scenario: add items to the shopping cart
When I click on element located by `xpath((//*[@data-test="inventory-item-name"])[<itemNumber>])`
When I wait until element located by `testId(<image>)` appears
Then `${current-page-url}` is equal to `https://www.saucedemo.com/inventory-item.html?id=<itemId>`
When I click on element located by `testId(add-to-cart)`
When I wait until element located by `testId(remove)` appears
When I click on element located by `testId(back-to-products)`
Examples:
|itemNumber|image                           |itemId|
|1         |item-sauce-labs-backpack-img    |4     |
|2         |item-sauce-labs-bike-light-img  |0     |
|3         |item-sauce-labs-bolt-t-shirt-img|1     |

Scenario: validate the number of items in the shopping cart
When I click on element located by `testId(shopping-cart-link)`
Then number of elements found by `xpath(//*[@class="cart_item"])` is EQUAL_TO `3`

Scenario: reset the app and logout from the app
When I click on element located by `xpath(//*[contains(text(), "Open Menu")])`
When I wait until element located by `testId(reset-sidebar-link)` appears
When I click on element located by `testId(reset-sidebar-link)`
When I click on element located by `testId(logout-sidebar-link)`
