*** Variables ***
${MaxLimit}    30s
${HealthInsurance}    (//p[contains(text(),"Health")]/parent::div)[2]
${Self}    //*[@data-gtm-form-interact-field-id="0"]
${ContinueButton1}    //button[@id="step1ContinueBtn"]
${ContinueButton2}    //button[@id="step2ContinueBtn"]
${ContinueButton3}    //button[@id="step3ContinueBtn"]
${ContinueButton4}    //button[@id="step4ContinueBtn"]
${CousmersAge}    //p[contains(text(),"Your age")]/parent::label
${City}    //input[@id="city"]
${FullName}    //input[@id="fullName"]
${Mobile}    //input[@id="mobile"]
${NoneOfThese}    //input[@name="noneOfThese"]
${Age18}    //*[@value="18"]

