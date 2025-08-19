/**
 * Given a running CAP service, the unit test should be able to get passed.
 *
 * @param {Function} GET - The `axios` function to send a GET request
 * @param {Function} POST - The `axios` function to send a POST request
 * @param {Function} PATCH - The `axios` function to send a PATCH request
 @param {Function} DELETE - The `axios` function to send a DELETE request
 * @param {Function} expect - The `chai` function to assert the response
 */
module.exports = async function(GET, POST, PATCH, DELETE, expect) {
  try {
    // Step 1: Create a new draft Tankers entity
    const createResponse = await POST('/service/demo_Koliba_2/Tankers', {
      ecv: 'AB1234',
      tankNumber: 'TN001',
      date: '2023-10-01',
      driver: 'John Doe',
 route: 'Route 66',
      ObjemCelkom: 0,
 line: 'Line 1'
    });

    // Check if the creation was successful
    expect(createResponse.status).to.be.oneOf([200, 201]);
    const tankerID = createResponse.data.ID;

    // Step 2: Activate the draft Tankers entity
    const activateResponse = await POST(`/service/demo_Koliba_2/Tankers(ID=${tankerID}, IsActiveEntity=false)/demo_Koliba_2Srv.draftActivate`);

    // Check if the activation was successful
   (activateResponse.status).to.be.oneOf([200, 201]);

    // Verify the ObjemCelkom field is updated correctly
    const getResponse = await GET(`/service/demo_Koliba_2/Tankers(ID=${tankerID}, IsActiveEntity=true)`);
    expect(getResponse.status).to.equal(200);
    expect(getResponse.data.ObjemCelkom).to.equal(0); // Assuming no purchases are linked yet

  } catch (error) {
    // Handle any errors that occur during the test
    console.error('Error during unit test:', error);
    expect.failUnit test failed with error: ${error.message}`);
  }
};