import { useState } from 'react';

import { useBackend } from '../backend';
import { Box, Button, Section, Stack } from '../components';
import { Window } from '../layouts';

type Stop = {
  id: string;
  name: string;
  z: number;
  occupied_by?: string | null;
};

type MultiElevatorData = {
  stops: Stop[];
  my_id: string;
  moving: boolean;
  current_stop: string | null;
};

export const MultiElevatorControl = () => {
  const { act, data } = useBackend<MultiElevatorData>();
  const { stops, my_id, moving, current_stop } = data;

  const [hoverPath, setHoverPath] = useState<string[] | null>(null);

  return (
    <Window width={500} height={600}>
      <Window.Content scrollable>
        <Section title="Elevator Network">
          <Stack vertical>
            {stops.map((stop) => (
              <Stack.Item key={stop.id}>
                <div
                  onMouseEnter={() => {
                    act('preview_path', { id: stop.id });
                    setHoverPath([stop.id]);
                  }}
                  onMouseLeave={() => setHoverPath(null)}
                >
                  <Button
                    selected={stop.id === current_stop}
                    color={
                      stop.occupied_by === my_id
                        ? 'yellow'
                        : stop.occupied_by
                          ? 'red'
                          : undefined
                    }
                    onClick={() => act('select_destination', { id: stop.id })}
                  >
                    {stop.name} (Z{stop.z})
                  </Button>
                </div>
              </Stack.Item>
            ))}
          </Stack>
        </Section>

        <Box mt={1}>
          <Button
            color="red"
            icon="stop"
            disabled={!moving}
            onClick={() => act('emergency_stop')}
          >
            Emergency Stop
          </Button>
        </Box>

        {hoverPath && (
          <Section title="Path Preview">
            <Box>{hoverPath.join(' → ')}</Box>
          </Section>
        )}
      </Window.Content>
    </Window>
  );
};
