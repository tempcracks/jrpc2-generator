# Calculator API Documentation

## Version: 1.0.0

## Methods


### divide

**Description:** Деление двух чисел

**Parameters:**

- `a` (number)  *(required)*

- `b` (number)  *(required)*


**Returns:** `number`

**Example:**
```json
{
    "jsonrpc": "2.0",
    "method": "divide",
    "params": ["a_example","b_example"],
    "id": 1
}
```

### subtract

**Description:** Вычитание двух чисел

**Parameters:**

- `a` (number)  *(required)*

- `b` (number)  *(required)*


**Returns:** `number`

**Example:**
```json
{
    "jsonrpc": "2.0",
    "method": "subtract",
    "params": ["a_example","b_example"],
    "id": 1
}
```

### add

**Description:** Сложение двух чисел

**Parameters:**

- `a` (number) Первое число *(required)*

- `b` (number) Второе число *(required)*


**Returns:** `number`

**Example:**
```json
{
    "jsonrpc": "2.0",
    "method": "add",
    "params": ["a_example","b_example"],
    "id": 1
}
```

### get_user

**Description:** Получение информации о пользователе

**Parameters:**

- `user_id` (integer) ID пользователя *(required)*


**Returns:** `object`

**Example:**
```json
{
    "jsonrpc": "2.0",
    "method": "get_user",
    "params": ["user_id_example"],
    "id": 1
}
```

### multiply

**Description:** Умножение двух чисел

**Parameters:**

- `a` (number)  *(required)*

- `b` (number)  *(required)*


**Returns:** `number`

**Example:**
```json
{
    "jsonrpc": "2.0",
    "method": "multiply",
    "params": ["a_example","b_example"],
    "id": 1
}
```

