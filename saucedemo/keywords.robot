*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER} 
    Maximize Browser Window
    Title Should Be    Swag Labs

Input Username
    [Arguments]    ${username}
    Input Text    id=user-name    ${username}

Input Password
    [Arguments]    ${password}
    Input Text    id=password    ${password}

Submit Login Button
    Click Button    LOGIN

Verify Error Message
    Element Text Should Be    css:h3[data-test="error"]    Epic sadface: Sorry, this user has been locked out.

Verify Success Message
    Element Text Should Be    class:product_label    Products

Checkout The Bagpack
    ${product_label}=    Get Text    xpath=//*[@id="item_4_title_link"]/div
    Log To Console    Product: ${product_label}
    Set Test Variable    ${product_label} 

    Click Element    xpath://div[@class='inventory_list']//div[1]//div[3]//button[1]
    Click Element    id:shopping_cart_container
    Click Element    class:checkout_button    

Fill Checkout Form
    [Arguments]    ${first_name}   ${last_name}   ${postal_code}
    Input Text    id:first-name    ${first_name}        
    Input Text    id:last-name     ${last_name}
    Input Text    id:postal-code   ${postal_code}
    Click Element    class:cart_button

Verify Payment Information
    Element Text Should Be    //*[@id="item_4_title_link"]/div     ${product_label}
    Click Element    class:cart_button
    Element Text Should Be    class:complete-header    THANK YOU FOR YOUR ORDER
