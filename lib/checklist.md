# Equipment Rental — Functional Checklist

## 1. Object initialization

Verify that your individual objects are initialized correctly.

- [ ] Equipment receives a unique ID.
- [ ] Equipment retains its name, category and daily rate.
- [ ] Equipment is initially available.
- [ ] Customer receives a unique ID.
- [ ] Customer retains its name.
- [ ] Customer starts with an empty rental collection.
- [ ] Inventory contains all eight equipment objects.
- [ ] Multiple equipment objects can share a name but have distinct IDs.

## 2. Equipment behavior

Verify that Equipment manages its own state.

- [ ] Checking out available equipment changes its availability to false.
- [ ] Checking in rented equipment changes its availability to true.
- [ ] Checking out unavailable equipment is rejected.
- [ ] Checking in already available equipment is rejected.
- [ ] Updating the daily rate changes the equipment's current rate.
- [ ] Zero or negative rate changes are rejected.
- [ ] Rejected operations leave existing state unchanged.

## 3. Inventory behavior

Verify collection-level knowledge and queries.

- [ ] Existing equipment can be retrieved by ID.
- [ ] Nonexistent equipment can be identified.
- [ ] All available equipment can be retrieved.
- [ ] All currently rented equipment can be retrieved.
- [ ] Inventory queries reflect equipment state changes.

## 4. Rental initialization

Verify that a valid transaction preserves the necessary information.

- [ ] Rental receives a unique ID.
- [ ] Rental references the correct Customer object.
- [ ] Rental references the correct Equipment object.
- [ ] Rental preserves the agreed duration.
- [ ] Rental captures the equipment's current daily rate.
- [ ] A successful rental starts in an active state.
- [ ] Changing the equipment's rate does not change an existing rental's captured rate.

## 5. Successful rental transaction

Verify collaboration between objects.

- [ ] A registered customer can rent available equipment.
- [ ] A successful transaction creates a Rental object.
- [ ] The equipment becomes unavailable.
- [ ] The customer's rental collection includes the Rental object.
- [ ] The system can retrieve the newly created rental.
- [ ] A customer can have multiple active rentals.
- [ ] Renting one piece of equipment does not affect unrelated equipment or customers.

## 6. Rejected rental transactions

Verify that failed operations do not corrupt state.

- [ ] Renting unavailable equipment is rejected.
- [ ] Renting nonexistent equipment is rejected.
- [ ] Renting under a nonexistent customer is rejected.
- [ ] A zero-day rental is rejected.
- [ ] A negative rental duration is rejected.
- [ ] A fractional rental duration is rejected.
- [ ] A rejected transaction does not create a recorded rental.
- [ ] A rejected transaction does not modify equipment availability.
- [ ] A rejected transaction does not modify customer history.

## 7. Successful return transaction

Verify the complete rental lifecycle.

- [ ] A customer can return equipment they currently rent.
- [ ] The associated Rental changes from active to completed.
- [ ] The equipment becomes available again.
- [ ] The final rental charge can be determined.
- [ ] The completed Rental remains in the customer's rental history.
- [ ] Returning one rental does not complete other active rentals.
- [ ] Returned equipment can be rented again.
- [ ] Renting the same equipment again creates a distinct transaction.

## 8. Rejected return transactions

Verify transaction integrity.

- [ ] Returning equipment that is not currently rented is rejected.
- [ ] Returning equipment rented by another customer is rejected.
- [ ] Completing an already completed rental is rejected.
- [ ] Rejected returns do not change equipment availability.
- [ ] Rejected returns do not change rental status or customer history.

## 9. Rental charges and discounts

Verify calculation accuracy and historical consistency.

- [ ] Base charge uses the agreed duration and captured daily rate.
- [ ] Rentals of 1–6 days receive no discount.
- [ ] Rentals of 7–13 days receive a 10% discount.
- [ ] Rentals of 14 or more days receive a 20% discount.
- [ ] Discounts apply to individual transactions.
- [ ] Final charges are rounded to two decimal places.
- [ ] Equipment rate changes affect future rentals.
- [ ] Equipment rate changes do not affect existing or completed rental charges.

## 10. Customer rental history

Verify derived information from transaction state.

- [ ] A customer's active rentals can be retrieved.
- [ ] A customer's completed rentals can be retrieved.
- [ ] Completing a rental changes the results of both history queries.
- [ ] Total completed rental charges can be calculated.
- [ ] Active rentals are excluded from completed rental charges.
- [ ] Repeated rentals of the same equipment remain distinct historical transactions.
- [ ] A customer with no rentals has an empty history and zero completed charges.

## 11. Business reporting

Verify application-wide queries and aggregation.

- [ ] All available equipment can be retrieved.
- [ ] All rented equipment can be retrieved.
- [ ] All active rentals can be retrieved.
- [ ] All completed rentals can be retrieved.
- [ ] Total completed rental revenue is accurate.
- [ ] Revenue grouped by equipment category is accurate.
- [ ] The highest-spending customer can be identified.
- [ ] Active rentals do not contribute to recognized revenue.

## 12. CLI integration — later

Connect the user interface after the underlying behavior works.

- [ ] User can view available equipment.
- [ ] User can view registered customers.
- [ ] User can initiate a rental.
- [ ] User can return equipment.
- [ ] User can change an equipment rate.
- [ ] User can view customer rental history.
- [ ] User can view the business report.
- [ ] Invalid input does not crash the application.
- [ ] User can perform repeated transactions without losing state.
- [ ] User can exit the application.