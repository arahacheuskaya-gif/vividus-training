GivenStories: /story/demo/Homepage_Demo.story

Scenario: Check the inventory and make screenshot
When I enter `${swagGoodUserName}` in field located by `xpath(//*[@data-test="username"])`
When I enter `${swagPassword}` in field located by `xpath(//*[@data-test="password"])`
When I click on a button with the name 'Login'
When I wait until element located by `caseSensitiveText(Products)` appears
Then the page has the relative URL '/inventory.html'
Then number of elements found by `xpath(//*[@class="inventory_item"])` is = `6`
When I take screenshot
