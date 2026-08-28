function GetFuncZeroPoint(func, left, right, accuracy)
	if func(left) * func(right) > 0 then
		return nil
	else
		if right - left <= accuracy * 2 then
			return (right + left) / 2
		else
			local mid = (right + left) / 2
			if func(mid) == 0 then
				return mid
			else
				if func(left) * func(mid) < 0 then
					return GetFuncZeroPoint(func, left, mid, accuracy)
				else
					return GetFuncZeroPoint(func, mid, right, accuracy)
				end
			end
		end
	end
end

local func = function(x)
	return x * x - 2
end

local left, right = 0, 2
local accuracy = 0.0001

local result = GetFuncZeroPoint(func, left, right, accuracy)
print("Function: x ^ 2 - 2")
print("Approximate Zero Point: " .. result)
print("Actual Function Value: " .. func(result))

os.execute("pause")
