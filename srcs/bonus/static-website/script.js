class Project {
	constructor(name, date, description, category, link) {
		this.name = name;
		this.date = date;
		this.description = description;
		this.category = category;
		this.link = link;
	}
}

const projects = new Array();

function setupProjects() {
	const github = "https://github.com/NestorNebula/";
	projects.push(
		new Project(
			"Libft",
			"November 2025",
			"Reimplementations of libc functions",
			"m0",
			github + "libft",
		),
	);
	projects.push(
		new Project(
			"ft_printf",
			"November 2025",
			"Reimplementaion of the printf C function",
			"m1",
			github + "ft_printf",
		),
	);
	projects.push(
		new Project(
			"get_next_line",
			"November 2025",
			"Reimplementation of the getline function",
			"m1",
			github + "get_next_line",
		),
	);
	projects.push(
		new Project(
			"Born2BeRoot",
			"December 2025",
			"Creation of a Virtual Machine",
			"m1",
			github + "born2beroot",
		),
	);
	projects.push(
		new Project(
			"So Long",
			"January 2026",
			"2D Game with MiniLibX",
			"m2",
			github + github + "so_long",
		),
	);
	projects.push(
		new Project(
			"push_swap",
			"January 2026",
			"Stack sorting algorithm",
			"m2",
			github + "push_swap",
		),
	);
	projects.push(
		new Project(
			"pipex",
			"January 2026",
			"Implementation of UNIX pipe mechanism",
			"m2",
			github + "pipex",
		),
	);
	projects.push(
		new Project(
			"minishell",
			"March 2026",
			"Simple shell program (with cmonmire)",
			"m3",
			github + "minishell",
		),
	);
	projects.push(
		new Project(
			"Philosophers",
			"March 2026",
			"Learning threads with the Dining Philosophers problem",
			"m3",
			github + "philosophers",
		),
	);
	projects.push(
		new Project(
			"NetPractice",
			"April 2026",
			"Introduction to computer networking",
			"m4",
			github + "netpractice",
		),
	);
	projects.push(
		new Project(
			"cub3d",
			"May 2026",
			"3D Game with Minilibx (with cmonmire)",
			"m4",
			github + "cub3d",
		),
	);
	// More coming soon!
}

function listenButtons() {
	const projectButtons = document.querySelectorAll(".project-button");

	projectButtons.forEach((button) => {
		button.addEventListener("click", () => {
			displayProject(projects.find((p) => p.name == button.textContent.trim()));
		});
	});
}

function displayProject(project) {
	if (!project) return;
	const name = document.getElementById("project-name");
	const date = document.getElementById("project-date");
	const description = document.getElementById("project-description");
	const link = document.getElementById("project-link");

	if (!name || !date || !description || !link) return;
	if (name.textContent == project.name) {
		name.textContent = "";
		date.textContent = "";
		description.textContent = "";
		link.href = "";
		link.className = "disabled";
	} else {
		name.textContent = project.name;
		date.textContent = project.date;
		description.textContent = project.description;
		link.href = project.link;
		link.className = project.category;
	}
}

setupProjects();
listenButtons();
