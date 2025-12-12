*** Settings ***
Documentation    Test Suite untuk Login, Sign Up, dan Navbar
Library          SeleniumLibrary
Resource         resources/common.robot

Suite Setup      Open Browser To Main Page
Suite Teardown   Close Browser

*** Variables ***
${URL}              http://localhost/php/TRASDOSPW-main/login.php
${BROWSER}          Chrome
${VALID_EMAIL}      abc01@gmail.com
${VALID_PASSWORD}   abc123
${NEW_EMAIL}        newuser@example.com
${NEW_PASSWORD}     NewPass123

*** Test Cases ***
Test Login Dengan Email Invalid
    [Documentation]    Test login dengan email yang salah
    [Tags]    login    negative
    Go To Login Page
    Input Email    invalid@example.com
    Input Password    ${VALID_PASSWORD}
    Click Login Submit
    Verify Error Message    Email tidak ditemukan!
    
Test Login Dengan Field Kosong
    [Documentation]    Test login tanpa mengisi field
    [Tags]    login    negative
    Go To Login Page
    Click Login Submit
    Verify Error Message    Email tidak ditemukan!

    
Test Sign Up Dengan Email Yang Sudah Terdaftar
    [Documentation]    Test registrasi dengan email yang sudah ada
    [Tags]    signup    negative
    Go To Sign Up Page
    Input Sign Up Email    ${VALID_EMAIL}
    Input Sign Up Password    ${NEW_PASSWORD}
    Input Confirm Password    ${NEW_PASSWORD}
    Click Signup Submit
    Verify Error Message    Email sudah terdaftar
    

Test Login Dengan Kredensial Valid
    [Documentation]    Test login dengan email dan password yang valid
    [Tags]    login    positive
    Go To Login Page
    Input Email    ${VALID_EMAIL}
    Input Password    ${VALID_PASSWORD}
    Click Login Submit
    Verify Login Success

Test Navbar Home Link
    [Documentation]    Test link Home pada navbar
    [Tags]    navbar
    Click Element    id=home-link
    
Test Navbar About Link
    [Documentation]    Test link About pada navbar
    [Tags]    navbar
    Click Element    id=about-link
    
Test Navbar Contact Link
    [Documentation]    Test link Contact pada navbar
    [Tags]    navbar
    Click Element    id=contact-link
    
Test Navbar Profile Link After Login
    [Documentation]    Test link Profile muncul setelah login
    [Tags]    navbar    login
    Go To Login Page
    Input Email    ${VALID_EMAIL}
    Input Password    ${VALID_PASSWORD}
    Click Login Submit
    Verify Navbar Link Exists    Profile
    Click Navbar Link    Profile
    Verify Current Page    ${URL}/profile
    
Test Navbar Logout Functionality
    [Documentation]    Test fungsi logout dari navbar
    [Tags]    navbar    logout
    Go To Login Page
    Input Email    ${VALID_EMAIL}
    Input Password    ${VALID_PASSWORD}
    Click Login Submit
    Click Navbar Link    Logout
    Verify User Logged Out

*** Keywords ***
Open Browser To Main Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    0.3s

Go To Login Page
    Go To    ${URL}
    Wait Until Page Contains Element    id:login-email

Go To Sign Up Page
    Click Element    id=signup-link
    Wait Until Page Contains Element    id:signup-email

Input Email
    [Arguments]    ${email}
    Input Text    id:login-email    ${email}

Input Password
    [Arguments]    ${password}
    Input Text    id:login-password    ${password}

Click Login Submit
    Click Button    id:login-submit

Click Signup Submit
    Click Button    id:signup-submit

Input Sign Up Email
    [Arguments]    ${email}
    Input Text    id:signup-email    ${email}

Input Sign Up Password
    [Arguments]    ${password}
    Input Text    id:signup-password    ${password}

Input Confirm Password
    [Arguments]    ${password}
    Input Text    id:signup-confirmpassword    ${password}

Click Signup Button
    Click Button    id:signup-button

Click Navbar Link
    [Arguments]    ${link_text}
    Click Link    ${link_text}
    Sleep    1s

Verify Login Success
    Page Should Contain    YAHM

Verify Sign Up Success
    Wait Until Page Contains    Registrasi berhasil
    Page Should Contain Element    id:success-message

Verify Error Message
    [Arguments]    ${error_text}
    Wait Until Page Contains    ${error_text}

Verify Current Page
    [Arguments]    ${expected_url}
    Location Should Be    ${expected_url}

Verify Navbar Link Exists
    [Arguments]    ${link_text}
    Page Should Contain Link    ${link_text}

Verify User Logged Out
    Page Should Contain Element    id:login-button
    Page Should Not Contain Link    Profile