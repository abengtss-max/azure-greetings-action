# Azure Greetings Action

A simple container action that greets Azure users.

## Usage

```yaml
- name: Greet User
  uses: YOUR-USERNAME/azure-greetings-action@v1
  with:
    azure-region: 'eastus'
    user-name: 'John Doe'