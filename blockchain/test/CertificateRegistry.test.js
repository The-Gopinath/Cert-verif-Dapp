const CertificateRegistry = artifacts.require("CertificateRegistry");

contract("CertificateRegistry", (accounts) => {
  let contract;
  const admin = accounts[0];
  const studentName = "Gopi";
  const course = "Blockchain";
  const institution = "VIT";
  const ipfsHash = "fake";

  beforeEach(async () => {
    contract = await CertificateRegistry.new({ from: admin });
  });

  it("should deploy the contract", async () => {
    assert(contract.address !== "");
  });

  it("should issue a certificate", async () => {
    await contract.issueCertificate(studentName, course, institution, ipfsHash, { from: admin });

    const cert = await contract.getCertificate(0);

    assert.equal(cert[0], studentName);
    assert.equal(cert[1], course);
    assert.equal(cert[2], institution);
    assert.equal(cert[4], ipfsHash);
    assert.equal(cert[5], true);  // validity
  });

  it("should revoke a certificate", async () => {
    await contract.issueCertificate(studentName, course, institution, ipfsHash, { from: admin });

    await contract.revokeCertificate(0, { from: admin });
    const cert = await contract.getCertificate(0);
    assert.equal(cert[5], false);
  });
});
