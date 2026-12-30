# Would both office gateways raise an alert?

**15 minutes · SQLite.** A shared IP can make unrelated sign-ins look connected. Predict the queue result for each fictional dataset before you run the check. Times are UTC on the same day. Each event comes from the same address as the other events in its table.

**A · Office gateway · 192.0.2.40**

| ID | Time | Account | Result |
|---:|---|---|---|
| 101 | 10:00 | lab.asha | Failure |
| 102 | 10:01 | lab.leo | Failure |
| 103 | 10:02 | lab.mina | Failure |
| 104 | 10:03 | lab.asha | Success |

**B · Branch gateway · 198.51.100.40**

| ID | Time | Account | Result |
|---:|---|---|---|
| 201 | 11:00 | lab.noor | Failure |
| 202 | 11:01 | lab.noor | Failure |
| 203 | 11:02 | lab.noor | Failure |
| 204 | 11:03 | lab.noor | Success |
| 205 | 11:04 | lab.noor | Success |

Use the rule from the [original investigation](../../README.md#fifteen-minute-sign-in-investigation). For each success, count failures from the same account and address within ten minutes, counting only those since its previous success. Three matching failures put that success in the queue.

**Make a call in two lines.** Which success would an IP-only rule put in the queue by mistake, and which log entry tipped you off? You can make your decision from the tables. The SQLite check is optional. [Share your two-line answer on GitHub](https://github.com/JijoShibu/soc-auth-investigation/issues/5).

Open [check.sql](check.sql) in DB Browser for SQLite and run it in the Execute SQL tab of an open database. With the SQLite command-line tool installed, open a terminal in this exercise folder and run:

```sh
sqlite3 -header -column ":memory:" ".read check.sql"
```

<details>
<summary>Compare your prediction with the worked answer</summary>

| Dataset | Expected rows | Reason |
|---|---:|---|
| A | 0 | Only event 101 belongs to the account that signs in at 104. An address-only count would pool three people's failures. |
| B | 1 | Event 204 follows three failures for lab.noor. Event 205 follows a success, which resets the count. |

The output row is success 204, lab.noor, 198.51.100.40, three failures, first failure 11:00 UTC and success 11:03 UTC. The sequence warrants checking the device, MFA outcome, or account owner's recollection. A person retrying a password could produce the same sequence.

</details>

**Reading real logs:** These are simplified portal events. In Windows event 4625, the target account identifies the account used in the failed attempt. The source network address, when present, identifies where the request came from. The failure reason can help distinguish a mistyped password from a locked account. The exercise data does not include that field. [Microsoft's field guide for event 4625](https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-10/security/threat-protection/auditing/event-4625)
