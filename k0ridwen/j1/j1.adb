with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Containers.Vectors;

procedure J1 is
	use Ada.Text_IO;
	package Integer_Vectors is new Ada.Containers.Vectors
		(Index_Type => Natural,
		 Element_Type => Integer);

	procedure Handle_File(File_Name : String; V : in out Integer_Vectors.Vector) is
		File : File_Type;
		Line : String(1..256);
		Last : Natural;
	begin
		Open(File, In_File, File_Name);
		while not End_Of_File(File) loop
			Get_Line(File, Line, Last);
			if Last > 0 then
				V.Append(Integer'Value(Line(1..Last)));
			end if;
		end loop;
		Close(File);
	end Handle_File;

	procedure Put_Pair(N, C : Integer) is
	begin
		Ada.Integer_Text_IO.Put(N, Width => 0);
		Put(": ");
		Ada.Integer_Text_IO.Put(C, Width => 0);
	end Put_Pair;

	type Trio is array (0..2) of Integer;

	Unique : Integer_Vectors.Vector;
	Counts : Integer_Vectors.Vector;
	Numbers : Integer_Vectors.Vector;

	Best : Trio := (others => 0);
	Best_I : Trio := (others => 0);
	Worst : Trio := (others => Integer'Last);
	Worst_I : Trio := (others => 0);
begin
	Handle_File("input.txt", Numbers);

	for N of Numbers loop
		declare
			Idx : constant Integer_Vectors.Extended_Index := Unique.Find_Index(N);
		begin
			if Idx = Integer_Vectors.No_Index then
				Unique.Append(N);
				Counts.Append(1);
			else
				Counts(Idx) := Counts(Idx) + 1;
			end if;
		end;
	end loop;

	for I in 0..Counts.Last_Index loop
		for K in Trio'Range loop
			if Counts(I) > Best(K) then
				for J in reverse K + 1..2 loop
					Best(J) := Best(J - 1);
					Best_I(J) := Best_I(J - 1);
				end loop;
				Best(K) := Counts(I);
				Best_I(K) := I;
				exit;
			end if;
		end loop;
	end loop;

	for I in 0..Counts.Last_Index loop
		for K in Trio'Range loop
			if Counts(I) < Worst(K) then
				for J in reverse K + 1..2 loop
					Worst(J) := Worst(J - 1);
					Worst_I(J) := Worst_I(J - 1);
				end loop;
				Worst(K) := Counts(I);
				Worst_I(K) := I;
				exit;
			end if;
		end loop;
	end loop;

	Put_Pair(Unique(Best_I(0)), Best(0));
	Put(" ; ");
	Put_Pair(Unique(Best_I(1)), Best(1));
	Put(" ; ");
	Put_Pair(Unique(Best_I(2)), Best(2));
	New_Line;
	Ada.Integer_Text_IO.Put(Unique(Best_I(0)) * Unique(Best_I(1)) * Unique(Best_I(2)), Width => 0);
	New_Line;

	Put_Pair(Unique(Worst_I(0)), Worst(0));
	Put(" ; ");
	Put_Pair(Unique(Worst_I(1)), Worst(1));
	Put(" ; ");
	Put_Pair(Unique(Worst_I(2)), Worst(2));
	New_Line;
	Ada.Integer_Text_IO.Put(Unique(Worst_I(0)) * Unique(Worst_I(1)) * Unique(Worst_I(2)), Width => 0);
	New_Line;
end J1;
