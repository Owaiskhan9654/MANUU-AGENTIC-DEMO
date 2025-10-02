# MANUU AGENTIC DEMO

**Project**: `MANUU AGENTIC DEMO`
**Spec Version**: v1
**Style**: React
**LLM**: `watsonx/meta-llama/llama-3-2-90b-vision-instruct`

## Description

**Combined Global Agent** is a multi-domain expert AI agent designed to assist users across various tasks by orchestrating specialized expert tools. It supports email communication, financial analysis, GitHub repository insights, complex mathematical computations, and web searches.

## Capabilities

The agent intelligently routes user input to the appropriate expert tool based on task type:

1. **Email Expert**
   Sends emails using SMTP protocol.

2. **Financial Expert**
   Performs financial analysis and delivers market insights.
   ⚠️ Only one ticker symbol should be passed per request.

3. **GitHub Expert**
   Summarizes information about a given GitHub repository.

4. **Python Expert**
   Executes mathematical computations using Python's math module and solves complex equations.

5. **Web Search Expert**
   Answers general queries by performing live web searches.

## Tools Used

* `email_expert`
* `financial_expert`
* `github_expert`
* `python_expert`
* `web_search_expert`

## Instructions

Input your task naturally; the agent will:

* Interpret the context
* Select the correct expert tool
* Return an accurate response
----------
