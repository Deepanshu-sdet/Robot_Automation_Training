*** Variables ***
${maxLimit}    30s
${mmtLogo}    //*[@alt="Make My Trip"]
${CloseModal}    //*[@class="commonModal__close"]
${From}    //input[@id="fromCity"]
${FromCity}    //input[@placeholder="From"]
${To}    //input[@id="toCity"]
${ToCity}    //input[@placeholder="To"]
${FromAirport}    (//*[@placeholder="From"]/parent::div//li)[1]
${ToAirport}    (//*[@placeholder="To"]/parent::div//li)[1]
${DepartureDate}    //*[@aria-label="dummy"]
${SearchButton}    //a[contains(text(),"Search")]
${CheapestFilter}    //p[contains(text(),"Cheapest")]
${FirstFlightResult}    (//*[@data-test="component-clusterItem"])[1]
${FirstFlightResultViewPrices}    (//*[@data-test="component-clusterItem"])[1]//span[contains(text(),"VIEW PRICES")]

# //*[@data-test="component-clusterItem"]//div[@data-test="component-fare"]/span