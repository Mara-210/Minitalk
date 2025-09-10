/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   client.c                                           :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: mramos-2 <mramos-2@student.42malaga.com    +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/07/23 10:46:59 by mramos-2          #+#    #+#             */
/*   Updated: 2025/09/09 12:41:53 by mramos-2         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "minitalk.h"

volatile sig_atomic_t g_ack_received = 0;

void	handle_ack(int sig)
{
	(void)sig;
	g_ack_received = 1;
}

void	send_char(int pid, char c)
{
	int	bit_index = 0;

	while (bit_index < 8)
	{
		g_ack_received = 0;
		if (c & (1 << (7 - bit_index)))
		{
			if (kill(pid, SIGUSR1) == -1)
			{
				write(2, "Error sending SIGUSR1\n", 22);
				exit(1);
			}
		}
		else
		{
			if (kill(pid, SIGUSR2) == -1)
			{
				write(2, "Error sending SIGUSR2\n", 22);
				exit(1);
			}
		}
		while (!g_ack_received)
			usleep(100);
		bit_index++;
	}
}

int	main(int argc, char **argv)
{
	int	pid;
	int	i;

	if (argc != 3)
	{
		write(2, "Usage: ./client <PID> <message>\n", 33);
		return (1);
	}
	pid = ft_atoi(argv[1]);
	if (pid <= 0)
		return (1);
	signal(SIGUSR1, handle_ack);

	i = 0;
	while (argv[2][i])
		send_char(pid, argv[2][i++]);
	send_char(pid, '\0');
	return (0);
}
