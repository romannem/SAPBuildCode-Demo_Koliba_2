/**
 * 
 * @On(event = { "CREATE","UPDATE" }, entity = "demo_Koliba_2Srv.Tankers")
 * @param {cds.Request} request - User information, tenant-specific CDS model, headers and query parameters
 * @param {Function} next - Callback function to the next handler
*/
module.exports = async function(request, next) {
    const { Purchases } = cds.entities;
    
    // Proceed with the next handler
    await next();

    // Get the tanker ID from the request data
    const tankerID = request.data.ID;

    // Check if tanker ID is defined
    if (tankerID) {
        // Calculate the total volume (ObjemCelkom) for the related purchases
        const purchases = await SELECT.from(Purchases).where({ tanker_ID: tankerID });
        
        const totalVolume = purchases.reduce((sum, purchase) => sum + (purchase.objem || 0), 0);

        // Update the ObjemCelkom field in the Tankers entity
        await cds.run(UPDATE('demo_Koliba_2Srv.Tankers').set({ ObjemCelkom: totalVolume }).where({ ID: tankerID }));
    }
};