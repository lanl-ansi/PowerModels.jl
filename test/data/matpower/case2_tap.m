function mpc = case2_tap
% Cheap generator at bus 1, load and expensive generator at bus 2, transformer with tap 0.9 between them.
mpc.version = '2';
mpc.baseMVA = 100.0;
mpc.bus = [
	1	3	0	0	0	0	1	0.91	0	100	1	0.92	0.90;
	2	2	150	0	0	0	1	1.00	0	100	1	1.10	1.00;
];
mpc.gen = [
	1	100	0	300	-300	1	100	1	300	0;
	2	50	0	300	-300	1	100	1	300	0;
];
mpc.gencost = [
	2	0	0	3	0	10	0;
	2	0	0	3	0	50	0;
];
mpc.branch = [
	1	2	0.001	0.02	0	100	100	100	0.9	0	1	-30	30;
];
