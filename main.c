// CG2028 Assignment, Sem 2, AY 2021/22
// (c) CG2028 Teaching Team, ECE NUS, 2021

#include <stdio.h>

#define DATAPOINT 8
#define CENTROID 2

int classification_cCode(int points[DATAPOINT][2], int centroids[CENTROID][2],
                         int labels[DATAPOINT]);
extern int classification(int points[DATAPOINT][2], int centroids[CENTROID][2]);

int main(void)
{
    const double points[DATAPOINT][2] = {
        {0.0, 0.0}, {0.0, 1.0}, {1.0, 1.0}, {1.0, 0.0},
        {3.0, 0.0}, {3.0, 1.0}, {4.0, 0.0}, {4.0, 1.0}
    };
    const double centroids[CENTROID][2] = {{0.0, 0.5}, {1.0, 1.5}};
    int points10[DATAPOINT][2];
    int centroids10[CENTROID][2];
    int labels[DATAPOINT];

    // Scale by 10 to represent tenths as integers for both classifiers.
    for (int i = 0; i < DATAPOINT; i++) {
        for (int j = 0; j < 2; j++) {
            points10[i][j] = (int)(points[i][j] * 10);
        }
        printf("point %d: (x:%d, y:%d)\n", i, points10[i][0], points10[i][1]);
    }

    for (int i = 0; i < CENTROID; i++) {
        for (int j = 0; j < 2; j++) {
            centroids10[i][j] = (int)(centroids[i][j] * 10);
        }
    }

    printf("C  : majority class %d\n", classification_cCode(points10, centroids10, labels));
    printf("asm: majority class %d\n", classification(points10, centroids10));

    for (;;) {
        // Stay here after printing the firmware demo results.
    }
}

int classification_cCode(int points[DATAPOINT][2], int centroids[CENTROID][2],
                         int labels[DATAPOINT])
{
    int distances[DATAPOINT][CENTROID];
    int counts[CENTROID] = {0, 0};

    for (int i = 0; i < DATAPOINT; i++) {
        for (int j = 0; j < CENTROID; j++) {
            int dx = points[i][0] - centroids[j][0];
            int dy = points[i][1] - centroids[j][1];
            distances[i][j] = dx * dx + dy * dy;
        }
        labels[i] = distances[i][0] < distances[i][1] ? 0 : 1;
        counts[labels[i]]++;
    }

    for (int i = 0; i < DATAPOINT; i++) {
        printf("point %d: squared distance to class 0 = %d, to class 1 = %d, class = %d\n",
               i, distances[i][0], distances[i][1], labels[i]);
    }
    return counts[1] > counts[0] ? 1 : 0;
}
