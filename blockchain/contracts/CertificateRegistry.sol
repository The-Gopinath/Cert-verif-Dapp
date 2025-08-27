pragma solidity ^0.8.13;

contract CertificateRegistry {
    address public admin;

    struct Certificate {
        address issuer;
        address recipient;
        string name;
        string course;
        string ipfsHash;
        uint timestamp;
    }

    Certificate[] public certificates;
    mapping(address => bool) public isInstitution;

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not admin");
        _;
    }

    modifier onlyInstitution() {
        require(isInstitution[msg.sender], "Not authorized institution");
        _;
    }

    constructor() {
        admin = msg.sender;
    }

    function addInstitution(address institution) public onlyAdmin {
        isInstitution[institution] = true;
    }

    function issueCertificate(
        address recipient,
        string memory name,
        string memory course,
        string memory ipfsHash
    ) public onlyInstitution {
        certificates.push(Certificate({
            issuer: msg.sender,
            recipient: recipient,
            name: name,
            course: course,
            ipfsHash: ipfsHash,
            timestamp: block.timestamp
        }));
    }

    function getCertificate(uint index) public view returns (Certificate memory) {
        require(index < certificates.length, "Invalid index");
        return certificates[index];
    }

    function totalCertificates() public view returns (uint) {
        return certificates.length;
    }
}
