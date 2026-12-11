with Ada.Text_IO;
with Ada.Strings.Fixed;
with Ada.Sequential_IO;

procedure J2 is
   use Ada.Text_IO;

   package Byte_IO is new Ada.Sequential_IO(Character);

   function Get_Pos(C : Character) return Integer is
   begin
      case C is
         when 'r' => return 0;
         when 'o' => return 1;
         when 'y' => return 2;
         when 'g' => return 3;
         when 'b' => return 4;
         when 'd' => return 5;
         when others => return -1;
      end case;
   end Get_Pos;

   F : Byte_IO.File_Type;
   Content : String(1..4_000_000);
   File_Size : Natural := 0;
   Total : Integer;
   D : Integer;
   Step : Integer;
begin
   Byte_IO.Open(F, Byte_IO.In_File, "input.txt");
   while not Byte_IO.End_Of_File(F) loop
      File_Size := File_Size + 1;
      Byte_IO.Read(F, Content(File_Size));
   end loop;
   Byte_IO.Close(F);

   Total := ((Get_Pos(Content(1)) - Get_Pos('r')) mod 6 + 6) mod 6;
   for I in 2..File_Size loop
      D := Get_Pos(Content(I)) - Get_Pos(Content(I - 1));
      if D /= 0 then
         Step := (D mod 6 + 6) mod 6;
      else
         Step := 6;
      end if;
      Total := Total + Step;
   end loop;

   -- p1
   Put_Line(Ada.Strings.Fixed.Trim(Integer'Image(Total), Ada.Strings.Left));

   -- p2
   Put_Line(Ada.Strings.Fixed.Trim(Integer'Image(File_Size * 6 - 5), Ada.Strings.Left));
end J2;
