// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

interface IEvaluationOracle {
    function isValidEvaluation(
        uint256 requestId,
        bytes32 evaluationHash
    ) external view returns (bool);
}

contract EP42Token is ERC20 {

	enum RequestStatus { Open, Finished }

	struct EvaluationRequest {
		address requester;
		address evaluator;
		uint256 stakedEP;
		bool subsidized;
		RequestStatus status;
	}

	uint256 public constant INITIAL_EP = 5;
	uint256 public constant SALES_DURATION = 1 days;
	uint256 public constant SALES_THRESHOLD = 50;

	IEvaluationOracle public oracle;

	uint256 public poolBalance;
	uint256 public salesEndTimestamp;

	mapping(address => bool) public hasClaimedInitial;
	mapping(uint256 => EvaluationRequest) public requests;

	uint256 public nextRequestsId;

	constructor(IEvaluationOracle _oracle) ERC20("42 Evaluation Point", "42EP") {
		oracle = _oracle;
	}

	function initialMint() external {
		_mint(msg.sender, INITIAL_EP);
	}
}
