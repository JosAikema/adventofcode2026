%dw 2.0
output application/json
import * from dw::core::Arrays
import * from dw::util::Coercions


var arr = payload splitBy /\r?\n/ 
---
(take(((((arr groupBy $) pluck $) map (value) -> {
    (dupNumber: toNumber(value[0])),
    (count: sizeOf(value))
}) filter ($ != {}) 
orderBy -$.count),3).dupNumber) reduce ($ * $$)
