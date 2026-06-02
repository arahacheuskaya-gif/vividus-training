Scenario: login and see the inventory
When I navigate to SauceDemo website homepage
When I login with user `${swagGoodUserName}` and password `${swagPassword}`
Then the page has the relative URL '/inventory.html'
Then number of elements found by `testId(inventory-item-description)` is = `6`

Scenario: add items to the shopping cart
When I click on element located by `testId(product-sort-container)`
When I wait until element located by `xpath(//*[contains(text(), "<sortingValue>")])` appears
When I click on element located by `xpath(//*[contains(text(), "<sortingValue>")])`
When I click on element located by `xpath((//*[contains(@data-test, "add-to-cart")])[1])`
When I change context to element located by `testId(shopping-cart-badge)`
When I save text of context element to SCENARIO variable `badgeCartValue`
When I reset context
Then `${badgeCartValue}` is equal to `<cartBadgeCount>`
Examples:
|sortingValue       |cartBadgeCount|
|Price (low to high)|1             |
|Price (high to low)|2             |

Scenario: populate checkout data
When I click on element located by `testId(shopping-cart-link)`
When I click on element located by `testId(checkout)`
When I enter `#{generate(Name.firstName)}` in field located by `testId(firstName)`
When I enter `#{generate(regexify '[A-Z]{1}[a-z]{14}')}` in field located by `testId(lastName)`
When I enter `#{generate(regexify '[A-Z]{3}-[0-9]{5}')}` in field located by `testId(postalCode)`
When I ${baselineAction} baseline with name `checkoutOverviewPage` ignoring:
|ELEMENT                           |ACCEPTABLE_DIFF_PERCENTAGE|
|By.xpath(//*[@class="form_group"])|5                         |

Scenario: validate order summary and complete order
When I click on element located by `testId(continue)`
When I ${baselineAction} baseline with name `checkoutSummaryPage` ignoring:
|ACCEPTABLE_DIFF_PERCENTAGE|
|5                         |
When I change context to element located by `xpath((//*[@class="inventory_item_price"])[1])`
When I save text of context element to SCENARIO variable `firstPrice`
When I reset context
Given I initialize SCENARIO variable `firstItemPrice` with value `#{substringAfter(${firstPrice}, $)}`
When I change context to element located by `xpath((//*[@class="inventory_item_price"])[2])`
When I save text of context element to SCENARIO variable `secondPrice`
When I reset context
Given I initialize SCENARIO variable `secondItemPrice` with value `#{substringAfter(${secondPrice}, $)}`
When I change context to element located by `testId(subtotal-label)`
When I save text of context element to SCENARIO variable `subtotalPrice`
When I reset context
Given I initialize SCENARIO variable `subtotalItemPrice` with value `#{substringAfter(${subtotalPrice}, Item total: $)}`
Then `#{eval(${firstItemPrice} + ${secondItemPrice})}` is = `${subtotalItemPrice}`
When I change context to element located by `testId(total-label)`
When I save text of context element to SCENARIO variable `totalPrice`
When I reset context
Given I initialize SCENARIO variable `totalItemsPrice` with value `#{substringAfter(${totalPrice}, Total: $)}`
When I change context to element located by `testId(tax-label)`
When I save text of context element to SCENARIO variable `taxAmount`
When I reset context
Given I initialize SCENARIO variable `itemsTax` with value `#{substringAfter(${taxAmount}, Tax: $)}`
Then `#{round(#{eval((${firstItemPrice} + ${secondItemPrice}) + ${itemsTax})}, 2)}` is = `${totalItemsPrice}`
When I click on element located by `testId(finish)`
When I change context to element located by `testId(complete-header)`
When I save text of context element to SCENARIO variable `gratefulMessage`
When I reset context
Then `${gratefulMessage}` is equal to `Thank you for your order`
