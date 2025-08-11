*** Settings ***
Documentation   APP Testing for Lion Parcel - Cek Tarif
Library  AppiumLibrary
Resource  variables.robot
Resource  keywords.robot

*** Test Cases ***
Cek Tarif Test
  [Tags]    Positive
  Given Start Android App
  When Going to Cek Tarif Page
  And Input Address  Pangandaran
  And Choose Top Address
  Then Submit Cek Tarif
  Then Verify Total Tariff    Rp22.500

Cek Tarif Negative Test
  [Tags]    Negative
  Given Start Android App
  When Going to Cek Tarif Page
  And Input Address  I
  Then Verify Validation Search    Minimal 3 karakter