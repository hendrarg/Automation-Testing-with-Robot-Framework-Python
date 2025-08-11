*** Keywords ***
Start Android App
    Open Application    http://localhost:4723/wd/hub
    ...    platformName=${ANDROID_PLATFORM_NAME}
    ...    deviceName=${ANDROID_DEVICE_NAME}
    ...    platformVersion=${ANDROID_PLATFORM_VERSION}
    ...    appPackage=${ANDROID_APP_PACKAGE}
    ...    appActivity=${ANDROID_APP_ACTIVITY}
    ...    automationName=${ANDROID_AUTOMATION_NAME}
    ...    noReset=${ANDROID_NO_RESET}
    Sleep    1s

Going to Cek Tarif Page
    Wait Until Element Is Visible    xpath=(//android.widget.ImageView[@content-desc="Ini merupakan sebuah gambar"])[5]
    Tap    xpath=(//android.widget.ImageView[@content-desc="Ini merupakan sebuah gambar"])[5]
    Wait Until Element Is Visible  id=com.lionparcel.services.consumer:id/txtToolbarTitle

Input Address
  [Arguments]  ${Address}
  Tap    id=com.lionparcel.services.consumer:id/edtDestinationAddress
  Input Text  id=com.lionparcel.services.consumer:id/edtRouteSearch  ${Address}

Choose Top Address
  Wait Until Element Is Visible  xpath=(//android.widget.LinearLayout[@resource-id="com.lionparcel.services.consumer:id/llDestinationRoute"])[1]
  Tap   xpath=(//android.widget.LinearLayout[@resource-id="com.lionparcel.services.consumer:id/llDestinationRoute"])[1]


Submit Cek Tarif
  Tap    Android=new UiSelector().resourceId("com.lionparcel.services.consumer:id/btnCheckTariff")
  Element Should Be Visible  Android=new UiSelector().className("android.widget.LinearLayout").instance(11)
  Tap   Android=new UiSelector().text("Rp22.500")
  Tap    Android=new UiScrollable(new UiSelector().scrollable(true)).scrollIntoView(new UiSelector().resourceId("com.lionparcel.services.consumer:id/txtTotalTariffEstimation"))


Verify Total Tariff
  [Arguments]  ${text}
  Element Text Should Be  Android=new UiSelector().resourceId("com.lionparcel.services.consumer:id/txtTotalTariffEstimation")  ${text}

Verify Validation Search
  [Arguments]  ${text}
  Element Text Should Be  xpath=//android.widget.TextView[@resource-id="com.lionparcel.services.consumer:id/txtErrorMessage"]  ${text}