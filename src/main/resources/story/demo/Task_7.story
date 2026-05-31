Scenario: login and see the inventory
When I navigate to SauceDemo website homepage
When I login with user `${swagGoodUserName}` and password `${swagPassword}`
Then the page has the relative URL '/inventory.html'
Then number of elements found by `testId(inventory-item-description)` is = `6`

Scenario: add items to the shopping cart
When I click on element located by `xpath((//*[@data-test="inventory-item-name"])[1])`
When I wait until element located by `testId(item-sauce-labs-backpack-img)` appears
Then `${current-page-url}` is equal to `https://www.saucedemo.com/inventory-item.html?id=4`
When I click on element located by `testId(add-to-cart)`
When I wait until element located by `testId(remove)` appears

Scenario: populate checkout data
When I click on element located by `testId(shopping-cart-link)`
Then number of elements found by `testId(inventory-item)` is EQUAL_TO `1`
When I click on element located by `testId(checkout)`
When I enter `#{generate(Name.firstName)}` in field located by `testId(firstName)`
When I enter `#{generate(regexify '[A-Z]{1}[a-z]{14}')}` in field located by `testId(lastName)`
When I enter `#{generate(regexify '[A-Z]{3}-[0-9]{5}')}` in field located by `testId(postalCode)`
When I take screenshot

Scenario: complete checkout process
When I click on element located by `testId(continue)`
When I click on element located by `testId(finish)`
Then `${current-page-url}` is equal to `https://www.saucedemo.com/checkout-complete.html`
When I change context to element located by `testId(complete-header)`
When I save text of context element to SCENARIO variable `gratefulMessage`
Given I initialize scenario variable `savedMessage` with value `#{loadResource(/data/message.txt)}`
Then `#{eval("${gratefulMessage}" == "${savedMessage}")}` is equal to `true`
