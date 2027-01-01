Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798847646;
	b=TA4Z7ZjIMiZBDRt8rmbrmYacz0t/ZG7dCegtGKPHBOlvh05h+zlEif5XI+2V9/wsSe26
	 u1lowEyz6RiGNcq+IDjSS7RX/r3vJOAY9ig2+D7jAkrhxBVL1WndfSPOG64qmWIJea0nW
	 lr6rh9vyjf62vziLgPw2HAkpQAe60Z60qVBXw+RsRK59OrXN906pGXBJjWAL6N3FLm8wi
	 GmQrBeQeiiDUo1t/NXimZbnsrnQV2hWjY02eurkc+qoDaUrv8+9hGDUP8dmfZu6RyHQgh
	 8/0o5l1r+hiZHl2gGQ3xR8aGdwHmrrbYeEBXg4eN7v217CQjiioWRtlEkdO3+roaqKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798847646;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=x7nox4foMKz4FXf1fW5i76wfFNmEHTCIXRpC+FPVwVY=;
	b=U0tnLyV0LSSvO3Bq40GQZ5Of4JjK66c8hxUGsxDvp/qbGr/HvIbTkJZVCAxzlFAJRa0A
	 dW5M9GmhkljZuxLvCDFRyiUJ0PUc6B0n5nFm1v1/KKO0SEW1e3FmBe8fJd98e0ctZOLA4
	 7m2g9QnUWQZ23iC1WQS+1vpSzkL5ZZ1Cc1Zq2s5J6b3BUKbWQl3VGVBWLSYC8XJVSMVQ9
	 tHPy2WlnwZG03BrinZ2dtq4B5BH9ZMv45jrJBWcVBLkkp9uqcZi3eIwQGK2MvWNMl/TCV
	 X6IJb51P5GshL89OAUu5s/XBzZgBS/xXbj3MH9ehjVFtRbZw85HFifuia9tjoMFf1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcLEbpAs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 10C57606A31F;
	Fri,  1 Jan 2027 23:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcLEbpAs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 377651F000C4;
	Fri,  1 Jan 2027 23:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798847645;
	bh=x7nox4foMKz4FXf1fW5i76wfFNmEHTCIXRpC+FPVwVY=;
	h=From:To:Cc:Subject:Date;
	b=EcLEbpAsDrMtEhv1M16VMQfvKfSljd7R3Y8PPmfJ0b/FMvbnxsPgB9dRQsTspgPv1
	 ar09PF8M1djuX3fOzJxO24rlM3wPckui0ZRXPNtc2Liws0xmIO45MgBGJQh5EFYSMg
	 bIMXM0Gf4eDYASKqiS9dK4BLMRMhhf8a60JBbMlk+YDGQGx65cvrnsaahjlZ/GGoze
	 J5fUJloHI4X3B9rsi+D2dG1Nuj7DbFAEQz7Zr27820sCzIOTJYUSO5n2dDKQLCUlnd
	 GTM3v6IrFfvvM9Ur6DpAcB5FtDPzyoe/wCzGoUMqKGsBHbWSybIBLlhQtGYAIjAm+Y
	 J7s5rPkiIgyug==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-bugs@googlegroups.com, Chase Fiore <chasefiore@gmail.com>, <linux-sound@vger.kernel.org>, "Jaroslav Kysela" <perex@perex.cz>, "Takashi Iwai" <tiwai@suse.com>, "Takashi Iwai" <tiwai@suse.de>
Cc: stable@vger.kernel.org, syzbot@lists.linux.dev, zzzccc427@gmail.com
Subject: [PATCH] ALSA: pcm: Fix race between non-atomic ops and drain
Message-ID: <0194bfbb-9316-4658-ae48-8fc293c86ecf@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Fri,  1 Jan 2027 23:54:05 +0000 (UTC)

From: Chase Fiore <chasefiore@gmail.com>

Commit acac7b5e07349 ("ALSA: pcm: Fix race between non-atomic ops and
trigger-start") prevented SNDRV_PCM_IOCTL_START from starting a stream
during concurrent non-atomic operations (hw_params, hw_free, and prepare)
by checking atomic_read(&runtime->buffer_accessing) < 0 in
snd_pcm_pre_start(). However, SNDRV_PCM_IOCTL_DRAIN was overlooked: for a
playback stream in SNDRV_PCM_STATE_PREPARED with queued data,
snd_pcm_do_drain_init() calls snd_pcm_do_start() and snd_pcm_post_start()
directly, bypassing snd_pcm_pre_start().

When snd_pcm_drain() races with a concurrent snd_pcm_prepare(),
snd_pcm_hw_params(), or snd_pcm_hw_free(), the drain path starts the stream
and sets runtime->state to SNDRV_PCM_STATE_DRAINING while the non-atomic
operation holds runtime->buffer_accessing < 0. Once the non-atomic
operation completes, it overwrites runtime->state back to PREPARED, SETUP,
or OPEN while the hardware timer remains active and runtime->stop_operating
stays false. Because snd_pcm_running() is now false, period callbacks
return early without completing the drain, and closing the stream skips
both the stop trigger and snd_pcm_sync_stop(). On snd-dummy,
dummy_hrtimer_free() then frees an active hrtimer, triggering an ODEBUG
warning ("ODEBUG: free active" with hint dummy_hrtimer_callback).

Add the atomic_read(&runtime->buffer_accessing) < 0 check returning -EBADFD
to snd_pcm_pre_drain_init(), matching snd_pcm_pre_start(). Because
non-atomic operations hold buffer_accessing < 0 across their state checks
and final state updates, and snd_pcm_action(&snd_pcm_action_drain_init,
...) validates and transitions the substream (and any linked substreams)
under the stream lock, this prevents draining from starting a stream during
concurrent non-atomic state transitions without blocking normal
positive-count buffer accesses.

Also convert the initial pause-resume block in snd_pcm_drain() to
scoped_guard(pcm_stream_lock_irq, substream) and perform the same
buffer_accessing < 0 check there to avoid spuriously unpausing a paused
stream (for example, during a concurrent snd_pcm_reset()) only to fail
later in snd_pcm_pre_drain_init(). The check in snd_pcm_pre_drain_init()
remains necessary because the stream lock is released across
snd_pcm_update_linked_hw_ptr() and because it validates all substreams in a
linked group before any do_action runs.

Fixes: acac7b5e0734 ("ALSA: pcm: Fix race between non-atomic ops and trigger-start")
Assisted-by: Gemini:gemini-helium Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+b7d14fce3b99beadd809@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=b7d14fce3b99beadd809
Link: https://syzkaller.appspot.com/ai_job?id=84bda566-0139-4c22-b961-48d6b24fe43e
Signed-off-by: Chase Fiore <chasefiore@gmail.com>

---
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 50239b769..850d907d0 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2169,6 +2169,8 @@ static int snd_pcm_pre_drain_init(struct snd_pcm_substream *substream,
 	case SNDRV_PCM_STATE_SUSPENDED:
 		return -EBADFD;
 	}
+	if (atomic_read(&runtime->buffer_accessing) < 0)
+		return -EBADFD; /* during hw_params, hw_free or prepare */
 	runtime->trigger_master = substream;
 	return 0;
 }
@@ -2259,11 +2261,13 @@ static int snd_pcm_drain(struct snd_pcm_substream *substream,
 	} else if (substream->f_flags & O_NONBLOCK)
 		nonblock = 1;
 
-	snd_pcm_stream_lock_irq(substream);
-	/* resume pause */
-	if (runtime->state == SNDRV_PCM_STATE_PAUSED)
-		snd_pcm_pause(substream, false);
-	snd_pcm_stream_unlock_irq(substream);
+	scoped_guard(pcm_stream_lock_irq, substream) {
+		if (atomic_read(&runtime->buffer_accessing) < 0)
+			return -EBADFD;
+		/* resume pause */
+		if (runtime->state == SNDRV_PCM_STATE_PAUSED)
+			snd_pcm_pause(substream, false);
+	}
 
 	result = snd_pcm_update_linked_hw_ptr(substream);
 	if (result < 0)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
The person who has signed off on the patch is responsible for
addressing comments.
syzbot engineers can be reached at syzkaller@googlegroups.com.
