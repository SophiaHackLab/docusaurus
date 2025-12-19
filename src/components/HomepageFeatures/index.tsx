import type {ReactNode} from 'react';
import clsx from 'clsx';
import Heading from '@theme/Heading';
import styles from './styles.module.css';

type FeatureItem = {
  title: string;
  icon: string;
  description: ReactNode;
};

const FeatureList: FeatureItem[] = [
  {
    title: 'Collaborative Space',
    icon: '◆',
    description: (
      <>
        A physical and digital environment where diverse minds converge.
        Engineers, artists, scientists, and entrepreneurs working together
        on projects that matter.
      </>
    ),
  },
  {
    title: 'Open Knowledge',
    icon: '◇',
    description: (
      <>
        Sharing expertise, tools, and resources freely. Building a community
        where learning is continuous and knowledge flows without barriers.
      </>
    ),
  },
  {
    title: 'Experimental Culture',
    icon: '◈',
    description: (
      <>
        A space for experimentation, prototyping, and pushing boundaries.
        Where failure is learning and innovation is encouraged.
      </>
    ),
  },
];

function Feature({title, icon, description}: FeatureItem) {
  return (
    <div className={clsx('col col--4')}>
      <div className={styles.featureIcon}>
        <span className={styles.iconGlyph}>{icon}</span>
      </div>
      <div className={styles.featureContent}>
        <Heading as="h3" className={styles.featureTitle}>{title}</Heading>
        <p className={styles.featureDescription}>{description}</p>
      </div>
    </div>
  );
}

export default function HomepageFeatures(): ReactNode {
  return (
    <section className={styles.features}>
      <div className="container">
        <div className="row">
          {FeatureList.map((props, idx) => (
            <Feature key={idx} {...props} />
          ))}
        </div>
      </div>
    </section>
  );
}
