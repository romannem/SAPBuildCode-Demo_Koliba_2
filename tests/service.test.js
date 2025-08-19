const test_tankers_logic = require('./code/test-tankers-logic');
const cds = require('@sap/cds/lib');
const {
  GET,
  POST,
  PATCH,
  DELETE,
  expect
} = cds.test(__dirname + '../../', '--with-mocks');
cds.env.requires.auth = {
  kind: "dummy"
};
describe('Service Testing', () => {
  it('test tankers-logic', async () => {
    await test_tankers_logic(GET, POST, PATCH, DELETE, expect);
  });
});