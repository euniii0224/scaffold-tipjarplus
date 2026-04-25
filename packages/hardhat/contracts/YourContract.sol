// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

contract TipJarPlus {
    address public owner;

    struct Tip {
        address tipper;
        uint256 amount;
        string message;
        uint256 timestamp;
    }

    Tip[] private tips;

    mapping(address => uint256) public totalTippedBy;

    uint256 public totalTipsReceived;
    uint256 public totalTipsCount;

    event TipReceived(address indexed tipper, uint256 amount, string message, uint256 timestamp);

    event TipWithdrawn(address indexed owner, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can call this function.");
        _;
    }

    constructor(address _owner) {
        owner = _owner;
    }

    function tip(string memory _message) public payable {
        require(msg.value > 0, "You must send a tip to use this function.");

        tips.push(Tip({ tipper: msg.sender, amount: msg.value, message: _message, timestamp: block.timestamp }));

        totalTippedBy[msg.sender] += msg.value;
        totalTipsReceived += msg.value;
        totalTipsCount += 1;

        emit TipReceived(msg.sender, msg.value, _message, block.timestamp);
    }

    function withdrawTips() public onlyOwner {
        uint256 contractBalance = address(this).balance;
        require(contractBalance > 0, "There are no tips to withdraw.");

        (bool success, ) = payable(owner).call{ value: contractBalance }("");
        require(success, "Transfer failed.");

        emit TipWithdrawn(owner, contractBalance);
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    function getTipsCount() public view returns (uint256) {
        return tips.length;
    }

    function getTip(uint256 _index) public view returns (address, uint256, string memory, uint256) {
        require(_index < tips.length, "Invalid tip index.");

        Tip memory t = tips[_index];
        return (t.tipper, t.amount, t.message, t.timestamp);
    }

    function getAllTips() public view returns (Tip[] memory) {
        return tips;
    }

    function getTotalTippedBy(address _user) public view returns (uint256) {
        return totalTippedBy[_user];
    }
}
