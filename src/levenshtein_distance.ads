------------------------------------------------------------------------------------------
-- LEVENSHTEIN DISTANCE
--
-- Purpose:
--   Contains function to compute Levenshtein Distance
------------------------------------------------------------------------------------------
package Levenshtein_Distance is
   ---------------------------------------------------------------------------------------
   -- Distance
   --
   -- Purpose:
   --   Distance is a function to compute the Levenshtein Distance between two given word.
   -- Exceptions:
   --   None.
   ---------------------------------------------------------------------------------------
   function Distance (Word1 : String; Word2 : String) return Natural;

   function Ratio (Word1 : String; Word2 : String) return Float;
end Levenshtein_Distance;
